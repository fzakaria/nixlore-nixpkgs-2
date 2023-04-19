From: "heshdotcc" <heshdotcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdm: fails to create virtualenv
Date: Wed, 19 Apr 2023 15:35:35 +0000
Message-ID: <225730.c1514949711@nixpkgs.nixlore.dev>
In-Reply-To: <225730@nixpkgs.nixlore.dev>
References: <225730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225730#issuecomment-1514949711
X-GitHub-Login: heshdotcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, same issue:

```
% nix-shell -p nix-info --run "nix-info -m"
Python 3.11.1
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.93, NixOS, 23.05 (Stoat), 23.05.20230211.e5530ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
