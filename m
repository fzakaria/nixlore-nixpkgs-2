From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME System Monitor cannot kill a process owned by root
Date: Tue, 09 Aug 2022 09:18:58 +0000
Message-ID: <185764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185764
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to terminate or kill a process owned by root, it fails without asking for the password.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch System Monitor as normal user
2. Run some command as root for testing (e.g. `sudo sleep 666`)
3. Find the process in System Monitor, and try to kill it

### Expected behavior
It should ask for my password, and then kill the process.

### Screenshots
[录屏 2022年08月09日 17时03分30秒.webm](https://user-images.githubusercontent.com/12882091/183610413-b5d738b4-7051-4d02-8ff3-c49a5ba0cae2.webm)

### Notify maintainers
@jtojnar @bobby285271 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre398503.4bdf4169ad2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(yes): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185764
