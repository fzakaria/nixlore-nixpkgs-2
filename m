From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sphinx-5.3.0 on master
Date: Wed, 22 Feb 2023 09:48:49 +0000
Message-ID: <217647.c1439719710@nixpkgs.nixlore.dev>
In-Reply-To: <217647@nixpkgs.nixlore.dev>
References: <217647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217647#issuecomment-1439719710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce neither does hydra fail.

```
 ▶ nix build github:nixos/nixpkgs/master#python3Packages.sphinx
┏━ Build Planning:
┃ Evaluated 287 files, last one was '/nix/store/a512n7095n7q4dddyl6225wbb67fyvly-source/pkgs/development/python-modules/pbr/default.nix'
┣━━━
┗━ ∑︎ Finished at 10:50:06 after 14s
```
