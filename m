From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: init at 1.0.2
Date: Mon, 26 Dec 2022 08:19:07 +0000
Message-ID: <206720.rc1057129572@nixpkgs.nixlore.dev>
In-Reply-To: <206720.patch.2452bd1c491f@nixpkgs.nixlore.dev>
References: <206720@nixpkgs.nixlore.dev> <206720.patch.2452bd1c491f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206720#discussion_r1057129572
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/osv-scanner/default.nix b/pkgs/tools/security/osv-scanner/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  testers,
> +  osv-scanner,

you will be asked to use `nixpkgs-fmt`'s syntax:
```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
, testers
, osv-scanner
```
