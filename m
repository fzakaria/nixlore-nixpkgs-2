From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Musescore opens .zip instead of Ark
Date: Fri, 09 Apr 2021 17:07:20 +0000
Message-ID: <118916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118916
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When opening a .zip file in KDE, I would expect Ark to open it (it has always done that before). However, since I installed Musescore, musescore has priority over Ark to open zip, and therefore the opening crashes. I guess it's just matter of setting some priorities.

I know it's simple to override on user side, but I think to remember it's possible to override that directly in the `.desktop` file by putting a lower priority number, and it may help inexperienced users. Actually, I even think that Musescore should not open .zip at all since it can't deal with them properly.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Ark and Musescore in KDE
2. Open a .zip file
3. See error when Musescore (instead of Ark) opens it

**Notify maintainers**
@vandenoever @turio @ttuegel 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-unstable-21.03pre267299.5ff6700bb82, nixos-21.03pre267299.5ff6700bb82"`
 - channels(me): `"local-nixos-unstable-21.05pre279012.ad47284f8b0, home-manager, local-nixpkgs-unstable-21.03pre267409.f5daa8ab31f, nixos-20-03-20.03.3324.929768261a3, test, nixos-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118916
