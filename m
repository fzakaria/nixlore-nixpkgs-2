From: "ecribia" <ecribia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Webcord turns blank after a few seconds of use
Date: Mon, 11 Sep 2023 11:32:58 +0000
Message-ID: <254539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254539
X-GitHub-Login: ecribia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
webcord window turns blank after a few seconds of use.
The issue started about a week ago after an update.


running under -v gives this output:

Renderer process crashed - see https://www.electronjs.org/docs/tutorial/application-debugging for potential debugging information.


### Steps To Reproduce
Steps to reproduce the behavior:
1. install webcord on unstable branch
2. open app and wait for a few seconds


### Expected behavior
open the app without a crash


### Notify maintainers
@huantianad 


### Metadata
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.1, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/9incrwprw2s90minyy0gpmwbxmrkcx1v-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254539
