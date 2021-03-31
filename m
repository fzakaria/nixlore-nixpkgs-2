From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kreative-square-fonts: init at unstable-2021-01-29
Date: Wed, 31 Mar 2021 17:43:21 +0000
Message-ID: <111238.rc605097782@nixpkgs.nixlore.dev>
In-Reply-To: <111238.patch.73f574d1bc62@nixpkgs.nixlore.dev>
References: <111238@nixpkgs.nixlore.dev> <111238.patch.73f574d1bc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111238#discussion_r605097782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kreative-square-fonts/default.nix b/pkgs/data/fonts/kreative-square-fonts/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchFromGitHub }:
> +
> +fetchFromGitHub {
> +  pname = "kreative-square-fonts";
> +  # Upstream does not provide a version.
> +  version = "unstable-2021-01-29";

```suggestion
```

fetchFromGitHub does not accept this argument.
