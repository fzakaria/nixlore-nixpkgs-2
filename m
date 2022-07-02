From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord-spotify integration broken
Date: Sat, 02 Jul 2022 09:14:24 +0000
Message-ID: <179885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179885
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Discord's spotify integration (listen-along) feature does not work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open discord
2. Join a listening party / listen-along session
3. Spotify will open and play the first fraction of a second of the correct song
4. It will then pause and refuse to unpause

(if spotify is already open when the session is joined, a second spotify window will open and crash before drawing the spotify interface)

### Expected behavior
Spotify should play the correct song, and keep in time

### Notify maintainers
discord:
@ldesgoui 
@MP2E 
@devins2518 

spotify:
@edolstra 
@ftrvxmtrx 
@sheenobu 
@mudrii 
@timokau 
@Ma27 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.11 (Raccoon), 22.11.20220618.e0a4226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179885
