From: "ktak-007" <ktak-007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read only filesystem after suspending and waking up the system
Date: Mon, 29 May 2023 12:42:18 +0000
Message-ID: <228429.c1567091251@nixpkgs.nixlore.dev>
In-Reply-To: <228429@nixpkgs.nixlore.dev>
References: <228429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228429#issuecomment-1567091251
X-GitHub-Login: ktak-007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar problem, Lenovo T14 notebook, encrypted ext4:
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.112, NixOS, 22.11 (Raccoon), 22.11.4369.99fe1b87052`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
