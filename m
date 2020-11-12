From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.brotli: fix build
Date: Thu, 12 Nov 2020 13:48:52 +0000
Message-ID: <103489.c726088795@nixpkgs.nixlore.dev>
In-Reply-To: <103489@nixpkgs.nixlore.dev>
References: <103489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103489#issuecomment-726088795
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
NIX_PATH=nixpkgs=$PWD nix-build -E '{ pkgs ? import <nixpkgs> {} }: pkgs.nginx.override { modules = [ pkgs.nginxModules.brotli ]; }'
```
Do you have the sandbox ?
