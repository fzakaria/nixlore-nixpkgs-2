From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wavebox: does not build
Date: Sat, 26 Nov 2022 21:07:12 +0000
Message-ID: <203120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203120
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *X*

### Build log
```console
$ nix profile install nixpkgs#wavebox
error: builder for '/nix/store/5r4pzbkm7fza92lwzbjg6wpnf7xp3xrg-Wavebox_4_11_3_linux_x86_64.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/wavebox/waveboxapp/releases/download/v4.11.3/Wavebox_4_11_3_linux_x86_64.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     9    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download Wavebox_4_11_3_linux_x86_64.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/5r4pzbkm7fza92lwzbjg6wpnf7xp3xrg-Wavebox_4_11_3_linux_x86_64.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/jhdd2zpvdqx8s2jgd45cank9wj43234f-wavebox-4.11.3.drv' failed to build

```

### Additional context
The link is invalid.
Link used: 
https://github.com/wavebox/waveboxapp/releases/download/v4.11.3/Wavebox_4_11_3_linux_x86_64.tar.gz
Link to stable version tar is now:
https://download.wavebox.app/stable/linux/tar/Wavebox_10.107.16-2.tar.gz

### Notify maintainers
@r-ryantm 
@siraben 
@AndersonTorres 
@OmnipotentEntity 
@K900 
@Profpatsch 
@jtojnar 
@Mic92 
@flokli 
@ehmry 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.19.14-201.fsync.fc36.x86_64, Nobara Linux, 36 (Thirty Six), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(mikilio): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203120
