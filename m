From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next: 0.4.4 -> 0.5.0
Date: Wed, 29 Jun 2022 13:08:37 +0000
Message-ID: <178950.rc909610837@nixpkgs.nixlore.dev>
In-Reply-To: <178950.patch.c56404ff6ebc@nixpkgs.nixlore.dev>
References: <178950@nixpkgs.nixlore.dev> <178950.patch.c56404ff6ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178950#discussion_r909610837
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -4,14 +4,14 @@
> [...]
>    pname = "ckb-next";
>  
>    src = fetchFromGitHub {
>      owner = "ckb-next";
>      repo = "ckb-next";
>      rev = "v${version}";
> -    sha256 = "1fgvh2hsrm8vqbqq9g45skhyyrhhka4d8ngmyldkldak1fgmrvb7";
> +    sha256 = "sha256-yR1myagAqavAR/7lPdufcrJpPmXW7r4N4pxTMF6NbuE=";

```suggestion
    hash = "sha256-yR1myagAqavAR/7lPdufcrJpPmXW7r4N4pxTMF6NbuE=";
```
