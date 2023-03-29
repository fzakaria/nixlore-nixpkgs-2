From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdrangel: 7.10.0 -> 7.11.0
Date: Wed, 29 Mar 2023 19:51:44 +0000
Message-ID: <223124.rc1152413470@nixpkgs.nixlore.dev>
In-Reply-To: <223124.patch.b5af7c0f8e1c@nixpkgs.nixlore.dev>
References: <223124@nixpkgs.nixlore.dev> <223124.patch.b5af7c0f8e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223124#discussion_r1152413470
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dab_lib/default.nix b/pkgs/development/libraries/dab_lib/default.nix
> @@ -4,13 +4,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "dab_lib";
> -  version = "unstable-2021-12-28";
> +  version = "unstable-2023-03-25";

```suggestion
  version = "unstable-2023-03-02";
```

This should be the date of [the commit](https://github.com/JvanKatwijk/dab-cmdline/commit/d615e2ba085f91dc7764cc28dfc4c9df49ee1a93)
