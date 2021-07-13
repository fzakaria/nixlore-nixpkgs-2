From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use sha256
Date: Tue, 13 Jul 2021 14:33:59 +0000
Message-ID: <130097.rc668824645@nixpkgs.nixlore.dev>
In-Reply-To: <130097.patch.362176755027@nixpkgs.nixlore.dev>
References: <130097@nixpkgs.nixlore.dev> <130097.patch.362176755027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130097#discussion_r668824645
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -19,7 +19,7 @@ let
>    };
>  
>    # map: name -> fixed-output hash
> -  # sha1 in base32 was chosen as a compromise between security and length
> +  # sha256 in base32 was chosen as a compromise between security and length

```suggestion
```
