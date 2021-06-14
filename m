From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-fonts: unstable-2021-01-19 -> unstable-2021-06-12
Date: Mon, 14 Jun 2021 10:43:09 +0000
Message-ID: <126816.rc650837942@nixpkgs.nixlore.dev>
In-Reply-To: <126816.patch.77a7b33804df@nixpkgs.nixlore.dev>
References: <126816@nixpkgs.nixlore.dev> <126816.patch.77a7b33804df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126816#discussion_r650837942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -1,18 +1,18 @@
> [...]
>      repo = "fonts";
> -    rev = "a3a831f0fe44cd58465c6937ea06873728f2ba0d";
> -    sha256 = "19abx2bj7mkysv2ihr43m3kpyf6kv6v2qjlm1skxc82rb72xqhix";
> +    rev = "370c795d7e5f9b02db9a793c2779e2c8f94c6adc";
> +    sha256 = "sha256-XKjxmupY2KuefCtKZMXWaba1TnNwdYM/P0xGXOtBGmM=";
>    };
>  
>    phases = [ "unpackPhase" "patchPhase" "installPhase" ];

```suggestion
  dontBuild = true;
```
