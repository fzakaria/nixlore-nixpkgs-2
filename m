From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Thu, 28 May 2020 08:43:18 +0000
Message-ID: <89084.rc431676581@nixpkgs.nixlore.dev>
In-Reply-To: <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r431676581
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ech2";
> +      repo = "airwindows-ports";
> +      rev = "0.4.0";
> +      sha256 = "1ya4qbc63sb52nzisdapsydrnnpqnjsl5kgxibbr3dxf32474g89";
> +    };
> +    installPhase = "cp -r . $out";
> +  };

You can add the unfree license here and keep the main derivation MIT.
```suggestion
    meta.license = stdenv.lib.licenses.unfree;
  };
```
