From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pista: init at 0.1.5-unstable-2023-02-20
Date: Sun, 25 Aug 2024 18:12:23 +0000
Message-ID: <184768.rc1730406111@nixpkgs.nixlore.dev>
In-Reply-To: <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev> <184768.patch.309a71c19492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768#discussion_r1730406111
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:

```suggestion
{
  stdenv,
  lib,
  fetchFromGitHub,
  rustPlatform,
  darwin,
  zlib
}:
```
