From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garble: init at 2020-01-07
Date: Wed, 10 Feb 2021 09:40:26 +0000
Message-ID: <112631.rc573580027@nixpkgs.nixlore.dev>
In-Reply-To: <112631.patch.599132aff2ae@nixpkgs.nixlore.dev>
References: <112631@nixpkgs.nixlore.dev> <112631.patch.599132aff2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112631#discussion_r573580027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/garble.nix b/pkgs/build-support/go/garble.nix
> @@ -0,0 +1,23 @@
> [...]
> +, fetchFromGitHub
> +, lib
> +, ...
> +}:
> +buildGoModule rec {
> +  pname = "garble";
> +  version = "20200107";
> +  src = fetchFromGitHub {

```suggestion
  version = "20200107";

  src = fetchFromGitHub {
```
