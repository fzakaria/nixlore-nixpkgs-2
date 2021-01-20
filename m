From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 3.4.0 -> 4.0.0
Date: Wed, 20 Jan 2021 11:41:29 +0000
Message-ID: <106176.c763546367@nixpkgs.nixlore.dev>
In-Reply-To: <106176@nixpkgs.nixlore.dev>
References: <106176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106176#issuecomment-763546367
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mention here: https://github.com/NixOS/nixpkgs/pull/109253#issuecomment-763478305
Maybe we can make the k3sVersion easier to override? something like

```nix
{ lib, buildGoModule, fetchFromGitHub, installShellFiles
,  k3sVersion ? "1.19.4-k3s1" }:
```
