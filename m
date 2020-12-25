From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 2.0.0 -> 2.1.0
Date: Fri, 25 Dec 2020 03:20:55 +0000
Message-ID: <107554.rc548789128@nixpkgs.nixlore.dev>
In-Reply-To: <107554.patch.d1efd653afa8@nixpkgs.nixlore.dev>
References: <107554@nixpkgs.nixlore.dev> <107554.patch.d1efd653afa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107554#discussion_r548789128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -1,37 +1,21 @@
> [...]
> -, fetchFromGitHub
> -, makeWrapper
> -, nixosTests
> -, systemd
> -, fetchpatch
> -}:
> +{ stdenv, lib, buildGoModule, fetchFromGitHub, makeWrapper, nixosTests, systemd
> +, fetchpatch }:

```suggestion
{ stdenv, lib, buildGoModule, fetchFromGitHub, makeWrapper, nixosTests, systemd }:
```
