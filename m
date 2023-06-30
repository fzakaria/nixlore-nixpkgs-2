From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfstoneextract: init at 1.2
Date: Fri, 30 Jun 2023 17:00:08 +0000
Message-ID: <240583.rc1248092591@nixpkgs.nixlore.dev>
In-Reply-To: <240583.patch.74aa74f3784a@nixpkgs.nixlore.dev>
References: <240583@nixpkgs.nixlore.dev> <240583.patch.74aa74f3784a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240583#discussion_r1248092591
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wolfstoneextract/default.nix b/pkgs/games/wolfstoneextract/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "Utility to extract Wolfstone data from Wolfenstein II";
> +    homepage = "https://bitbucket.org/ecwolf/wolfstoneextract/src/master/";
> +    license = licenses.gpl3Only;

```suggestion
    license = with licenses; [ gpl3Only bsd3 ];
```
It seems to include bsd3.
https://bitbucket.org/ecwolf/wolfstoneextract/src/e1d37f2ad5b5207431fa6328cc0f6602960ebf66/src/doomerrors.h#lines-5:31
