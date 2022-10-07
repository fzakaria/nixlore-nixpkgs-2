From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add ory-cli
Date: Fri, 07 Oct 2022 07:59:56 +0000
Message-ID: <194826.rc989806246@nixpkgs.nixlore.dev>
In-Reply-To: <194826.r1134070380@nixpkgs.nixlore.dev>
References: <194826@nixpkgs.nixlore.dev> <194826.r1134070380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194826#discussion_r989806246
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ory-cli/default.nix b/pkgs/tools/admin/ory-cli/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, fetchFromGitHub, stdenv, pkgs }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ory-cli";
> +
> +  src = fetchFromGitHub {
> +    rev = "v0.1.43";

```suggestion
  name = "ory-cli";
  version = "0.1.43";

  src = fetchFromGitHub {
    rev = "v${version}";
```
