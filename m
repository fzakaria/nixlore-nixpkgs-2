From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Mon, 09 Jan 2023 11:44:44 +0000
Message-ID: <200864.c1375504505@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1375504505
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu yes, I'm building from `master` with some small upstreamed patches from myself because I find it easier to manage vs. overlays as I await the always-long review process (but nothing touching anything PHP-related).

```sh-session
$ nix-info -m                                                   
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.17, NixOS, 23.05 (Stoat), 23.05.20230108.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels($USER): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
