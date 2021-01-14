From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago 1.6.1 -> 1.8.0
Date: Thu, 14 Jan 2021 07:16:12 +0000
Message-ID: <109339.rc557091007@nixpkgs.nixlore.dev>
In-Reply-To: <109339.patch.bca9aa192a06@nixpkgs.nixlore.dev>
References: <109339@nixpkgs.nixlore.dev> <109339.patch.bca9aa192a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109339#discussion_r557091007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -6,17 +6,20 @@
> [...]
> +, fetchgit
> +, writeShellScriptBin
>  , cudnn ? null
>  , cudatoolkit ? null
>  , mesa ? null
>  , opencl-headers ? null
>  , ocl-icd ? null
> +, openssl ? null

```suggestion
, openssl
```

Despite being all over the place here this is not required if it is put behind lib.optional(s).
