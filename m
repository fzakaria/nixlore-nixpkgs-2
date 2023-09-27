From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: init at 0.2.0
Date: Wed, 27 Sep 2023 09:23:02 +0000
Message-ID: <257498.rc1338323530@nixpkgs.nixlore.dev>
In-Reply-To: <257498.patch.b75f6fb5db2f@nixpkgs.nixlore.dev>
References: <257498@nixpkgs.nixlore.dev> <257498.patch.b75f6fb5db2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257498#discussion_r1338323530
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildGo121Module
> +, fetchFromGitHub
> +, unzip
> +}:
> +
> +buildGo121Module rec {

As written above.

```suggestion
buildGoModule rec {
```
