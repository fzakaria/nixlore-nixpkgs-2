From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wapm-cli: init at 0.5.5
Date: Sat, 30 Jul 2022 17:32:53 +0000
Message-ID: <183477.rc933861022@nixpkgs.nixlore.dev>
In-Reply-To: <183477.patch.04bea1ac45da@nixpkgs.nixlore.dev>
References: <183477@nixpkgs.nixlore.dev> <183477.patch.04bea1ac45da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183477#discussion_r933861022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, lib
> +, libiconv
> +, openssl
> +, rustPlatform
> +, Security
> +, stdenv
> +, SystemConfiguration }:

```suggestion
, SystemConfiguration
}:
```
