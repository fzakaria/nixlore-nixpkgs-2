From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi 19.1 breaks HDMI audio output
Date: Fri, 09 Jul 2021 20:37:47 +0000
Message-ID: <129794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129794
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When my media computer got the upgrade of kodi to 19.1 it broke the HDMI audio output which was available before this update.

I have considered if it was any kernel upgrade because I went from 5.11 to 5.12 at the same time. I tried to downgrade to 5.10 and it still didn't work. Then I upgraded to 5.13 which still didn't work. Then I pulled in 5.11 from an old channel which still didn't work.

I do not run pulseaudio or pipewire on this machine, and it's in X11 (at least while on 19.0, maybe that's a difference I haven't spotted).

Currently the system is running on an up-to-date nixos-unstable channel with a pinned channel that provides a kodi 19.0 version to just have it working for now.

Any ideas on what to look into?

My system is on 87807e64a5e, but I pin it to an older commit in my config file: https://github.com/etu/nixconfig/commit/c33a85429e81cdaaf2f505c7ace9b8b9a7024dde

**Expected behavior**
I expect to be able to select HDMI outputs from the settings > system > audio settings

**Notify maintainers**
ping @NixOS/kodi 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result. - system: `"x86_64-linux"`

 - host os: `Linux 5.13.0, NixOS, 21.11pre301044.87807e64a5e (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre301044.87807e64a5e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129794
