From: "danielgomez3" <danielgomez3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar "wlr/workspaces" module unknown
Date: Fri, 14 Apr 2023 21:33:05 +0000
Message-ID: <157101.c1509301096@nixpkgs.nixlore.dev>
In-Reply-To: <157101@nixpkgs.nixlore.dev>
References: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101#issuecomment-1509301096
X-GitHub-Login: danielgomez3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is happening to me, despiting adding to both my home manager, and configuration.nix! (and done separately). I've tried everything so far in this thread.. I also generally have a lot of output error messages, although this isn't the hard part to debug:

```

 $ waybar                                                                                                                  [15:26:28]
[2023-04-14 15:27:18.946] [info] Using configuration file /home/daniel/.config/waybar/config
[2023-04-14 15:27:18.946] [info] Using CSS file //nix/store/371wyhrmqir1p7hk9p0mqbgfg7660y7b-waybar-0.9.17/etc/xdg/waybar/style.css
[2023-04-14 15:27:18.951] [warning] module wrl/workspaces: Unknown module: wrl/workspaces
[2023-04-14 15:27:18.972] [warning] module sway/mode: Disabling module "sway/mode", Socket path is empty
[2023-04-14 15:27:18.992] [warning] module sway/scratchpad: Disabling module "sway/scratchpad", Socket path is empty
[2023-04-14 15:27:18.997] [error] media stopped unexpectedly, is it endless?
[2023-04-14 15:27:19.014] [warning] module sway/window: Disabling module "sway/window", Socket path is empty
[2023-04-14 15:27:19.017] [warning] module backlight: Disabling module "backlight", No backlight found
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event16 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event15 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event14 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event13 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event12 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event11 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/mouse0 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/mice (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event10 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event9 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event8 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event7 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event6 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event5 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event4 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event3 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event2 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event1 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] Can't open /dev/input/event0 (are you in the input group?): EACCES Permission denied
[2023-04-14 15:27:19.017] [warning] module keyboard-state: Disabling module "keyboard-state", Failed to find keyboard device: EACCES Permission denied
[2023-04-14 15:27:19.038] [warning] module sway/language: Disabling module "sway/language", Socket path is empty
[2023-04-14 15:27:19.039] [warning] No batteries.
[2023-04-14 15:27:19.039] [warning] As using a timezone, some format args may be missing as the date library haven't got a release since 2018.
[2023-04-14 15:27:19.039] [warning] No battery named BAT2
[2023-04-14 15:27:19.172] [info] Bar configured (width: 1920, height: 30) for output: HDMI-A-1
[2023-04-14 15:27:20.016] [error] mpd: Failed to connect to MPD: Connection refused
[2023-04-14 15:27:22.019] [error] mpd: Failed to connect to MPD: Connection refused
```
