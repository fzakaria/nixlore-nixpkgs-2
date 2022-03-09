From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Wed, 09 Mar 2022 14:33:53 +0000
Message-ID: <162007.rc822711203@nixpkgs.nixlore.dev>
In-Reply-To: <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r822711203
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, rustPlatform, fetchFromGitea }:

```suggestion
{ lib, rustPlatform, fetchFromGitea }:
```

`stdenv` not used in this derivation
