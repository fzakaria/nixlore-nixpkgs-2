From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ncspot notifications not showing up in Dunst
Date: Sat, 30 Apr 2022 04:44:05 +0000
Message-ID: <170985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170985
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to get dunst to show notifications for ncspot, currently no notifications show with the notifications enabled in the ncspot config file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install ncspot
2. install dunst and libnotify (to be safe)
3. make sure to enable notifications in ncspot config file
4. play some music and change the songs
5. do the same with spotify to see expected notification banner

### Expected behavior
A notification should appear as it does with the spotify app, using the same settings as my other linux distributions.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@marsam @IvarWithoutBones 


### Metadata
jrgiacone@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05pre372961.e10da1c7f54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(jrgiacone): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170985
