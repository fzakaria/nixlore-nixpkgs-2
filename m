From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding mdfmt package
Date: Wed, 24 Aug 2022 07:23:01 +0000
Message-ID: <188040.rc953441910@nixpkgs.nixlore.dev>
In-Reply-To: <188040.patch.d1237874831d@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev> <188040.patch.d1237874831d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040#discussion_r953441910
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule rec {

```suggestion
{ lib
, buildGoModule
, fetchFromGitHub
}:

buildGoModule rec {
```
