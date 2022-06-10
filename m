From: "UdittLamba" <UdittLamba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Integrated webcam not being detected with nixOS 22.05
Date: Fri, 10 Jun 2022 02:55:09 +0000
Message-ID: <177121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177121
X-GitHub-Login: UdittLamba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Recently updated to nixOS and noticed my laptop's webcam is not being detected at all. I tried updating the kernel to the latest to see if that did something but nothing changed.

laptop model: `ASUSTeK COMPUTER INC. ASUS TUF Gaming A15 FA506QM_FA566QM`

### Steps to reproduce
Install GNOME nixOS 22.05 from the iso.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev
copying path '/nix/store/yjgdgysbfm79s3a5xjawcvz2qyfgpiw6-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.538.d9794b04bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177121
