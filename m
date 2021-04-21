From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcs: init at unstable-2021-04-07
Date: Wed, 21 Apr 2021 00:19:36 +0000
Message-ID: <120007.rc617116788@nixpkgs.nixlore.dev>
In-Reply-To: <120007.patch.981f2ec938db@nixpkgs.nixlore.dev>
References: <120007@nixpkgs.nixlore.dev> <120007.patch.981f2ec938db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120007#discussion_r617116788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dcs/default.nix b/pkgs/tools/text/dcs/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, python3
> +, perl
> +, zopfli
> +}:
> +buildGoModule {

```suggestion
}:

buildGoModule {
```
