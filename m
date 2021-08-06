From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell doesn't set PYTHONPATH variable
Date: Fri, 06 Aug 2021 20:52:48 +0000
Message-ID: <132929.c894512489@nixpkgs.nixlore.dev>
In-Reply-To: <132929@nixpkgs.nixlore.dev>
References: <132929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132929#issuecomment-894512489
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
{ pkgs ? import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixpkgs-21.05-darwin.tar.gz"; }) {} }:
let
  x = 1;
in (pkgs.python39.withPackages (p: with p; [ toml ])).env 
```
