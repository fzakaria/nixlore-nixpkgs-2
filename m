From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Wed, 11 May 2022 08:37:51 +0000
Message-ID: <172373.rc870027366@nixpkgs.nixlore.dev>
In-Reply-To: <172373.patch.294742618e53@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.patch.294742618e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r870027366
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  postFetch = ''
> +    mkdir -p $out/bin
> +    tar xf $downloadedFile --strip 1
> +    patchShebangs tinystatus
> +    mv tinystatus $out/bin/tinystatus
> +  '';

```suggestion
```

This can go now
