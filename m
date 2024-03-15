From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Fri, 15 Mar 2024 15:18:57 +0000
Message-ID: <171136.c1999891120@nixpkgs.nixlore.dev>
In-Reply-To: <171136@nixpkgs.nixlore.dev>
References: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136#issuecomment-1999891120
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, still experiencing this bug on nixos-unstable (24.05) and the fix @arbv provided made everything work as expected for me. 

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 24.05 (Uakari), 24.05.20240312.0ad13a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/k5l01g2zwhysjyl5zjvg5zxnj0lyxpp1-source`
```
