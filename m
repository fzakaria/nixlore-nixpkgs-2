From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flavours: 0.4.0 -> 0.5.0
Date: Tue, 29 Jun 2021 01:13:50 +0000
Message-ID: <128558.rc660211477@nixpkgs.nixlore.dev>
In-Reply-To: <128558.patch.e7b0b69a834b@nixpkgs.nixlore.dev>
References: <128558@nixpkgs.nixlore.dev> <128558.patch.e7b0b69a834b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128558#discussion_r660211477
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
> @@ -1,20 +1,29 @@
> [...]
> +    sha256 = "1bgi6p7l0bh9k4vkwvngk7q19ynia0z1ninb1cq8qnwwpll6kbya";
>    };
>  
>    buildInputs = [ ]
>      ++ lib.optionals stdenv.isDarwin [ libiconv ];
>  
> -  cargoSha256 = "sha256-I8ZH35L2CVLy6ypmdOPd8VEG/sQeGaHyT1HWNdwyZVo=";
> +  cargoSha256 = "sha256:07hwxhfcbqbwb3hz18w92h1lhdiwwy7abhwpimzx7syyavp4rmn4";

```suggestion
  cargoSha256 = "07hwxhfcbqbwb3hz18w92h1lhdiwwy7abhwpimzx7syyavp4rmn4";
```
