From: "purefan" <purefan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ferdium: Discord -> RTC-connecting
Date: Wed, 21 Jun 2023 12:01:38 +0000
Message-ID: <238961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238961
X-GitHub-Login: purefan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Describe the bug
Using Discord I am unable to do a voice call, discord displays "RTC Connecting" and never succeeds.
The suggested solution I have found is to open a large range of ports, I doubt this is the best solution but part of my intention with opening this issue is to start a discussion about what is a feasible solution. For example, can we request a smaller range from Discord? can we say that Ferdium opens a specific port and its up to the user to port forward? or perhaps opening that range of ports is ok...

### Steps To Reproduce
Steps to reproduce the behavior:
1. Just try to do a voice call with anyone

### Expected behavior
I expect to be able to hear and speak in a voice call

### Additional context
Several sources seem to indicate that the problem is related to opening ports 
[[1]](https://www.online-tech-tips.com/computer-tips/how-to-fix-a-discord-rtc-connecting-error/) [[2]](https://www.reddit.com/r/discordapp/comments/77cdq1/rtc_connecting_to_no_route_message_every_time_i/) [[3]](https://discord.com/developers/docs/topics/voice-connections)
> Discord uses a random UDP port between 50,000 and 65,535 to establish voice communications

### Notify maintainers
@magnouvean 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[purefan@nixos:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.553.e7603eba51f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(purefan): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238961
