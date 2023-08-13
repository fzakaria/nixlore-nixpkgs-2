From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nltkModels: init punkt at 3.8.1
Date: Sun, 13 Aug 2023 00:30:21 +0000
Message-ID: <248675.rc1292571911@nixpkgs.nixlore.dev>
In-Reply-To: <248675.patch.2e5377257a47@nixpkgs.nixlore.dev>
References: <248675@nixpkgs.nixlore.dev> <248675.patch.2e5377257a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248675#discussion_r1292571911
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/nltk_data/default.nix b/pkgs/tools/text/nltk_data/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      homepage = "https://github.com/nltk/nltk_data";
> +      license = licenses.asl20;
> +      platforms = platforms.unix;
> +      maintainers = with maintainers; [ happysalada ];
> +    };
> +  };
> +  makeNltkDataPackage = {pname, location}:
> +    stdenv.mkDerivation (base // {

```suggestion
    stdenvNoCC.mkDerivation (base // {
```
