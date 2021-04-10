From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyboard stops working for 50 minutes
Date: Sat, 10 Apr 2021 03:42:46 +0000
Message-ID: <118954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118954
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I finally create this bug report, but i still don't know much about the issue.

When i press the mute key on my keyboard several times, the computer does not compute any inputs for some time. It can be 5 minutes or 50. The keyboard still works, has power, but the computer seem to ignore all input.

The mouse still works. So it's not that USB stops working completely.

Sometimes it goes away when i open the on-screen keyboard.

I don't see anything relevant in the logs when this happens, so i have no clue what the issue is and how to fix it.

Do you noticed similar behavior or have a clue what could cause such issue?

**To Reproduce**
Steps to reproduce the behavior:

It happens when i watch youtube for hours and just use the keyboard to mute when ads play and unmute again when i have skipped them.

I can not reproduce it by quickly hitting the mute key 200 times. It seem to have a timing component where the key has to be pressed like every 5 minutes in 1 hour or so.

I have this issue multiple times a week since i'm currently watching youtube a lot... :grimacing: 

**Expected behavior**
the computer should be able to receive keyboard inputs

**Screenshots**
I noticed that text input fields look inactive when the system is in that state. So the system seam to know that there can't be any keyboard input.

For example the pantheon terminal:

When it can receive inputs there is a solid cursor blinking:

![Screenshot from 2021-04-10 05-02-18](https://user-images.githubusercontent.com/91113/114256514-031b0000-99ba-11eb-98c0-34953e6bbd48.png)

but when it's not, there is just a non-blinking outline:

![Screenshot from 2021-04-10 05-01-31](https://user-images.githubusercontent.com/91113/114256522-1928c080-99ba-11eb-9c5f-82ad06649052.png)

here is also a short video which shows also an additional issue with the files program that does not happen every time

https://youtu.be/RZwsGOoCOqw

**Additional context**
I use the pantheon desktop.

The full config is here: https://codeberg.org/davidak/nixos-config/src/commit/36be7df14e5b62d26adcea07b07c7d6fd01bba73/machines/gaming/configuration.nix

Right now i use the latest nixos-unstable, but had it also with 20.09 and i think 20.03. Before i don't had a keyboard with a mute key.

**Notify maintainers**
@worldofpeace do you have any idea which system component could cause this? do you ever heard of a similar issue?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre281538.9e377a6ce42 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre281538.9e377a6ce42, nixos-hardware, nixos-unstable-21.05pre281538.9e377a6ce42"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118954
