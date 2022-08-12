From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 17.1.4-51567 -> 18.0.0-53049
Date: Fri, 12 Aug 2022 10:19:03 +0000
Message-ID: <186121.rc944321905@nixpkgs.nixlore.dev>
In-Reply-To: <186121.patch.219c2c7942dc@nixpkgs.nixlore.dev>
References: <186121@nixpkgs.nixlore.dev> <186121.patch.219c2c7942dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186121#discussion_r944321905
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -56,8 +56,8 @@ stdenv.mkDerivation rec {
>      fi
>    '';
>  
> -  patches = lib.optional (lib.versionAtLeast kernel.version "5.18") ./prl-tools-5.18.patch
> -    ++ lib.optional (lib.versionAtLeast kernel.version "5.19") ./prl-tools-5.19.patch;
> +  # patches = lib.optional (lib.versionAtLeast kernel.version "5.18") ./prl-tools-5.18.patch
> +  #   ++ lib.optional (lib.versionAtLeast kernel.version "5.19") ./prl-tools-5.19.patch;

```suggestion
```

Remove these lines if they don't apply anymore.
