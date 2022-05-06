From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/shells: enable strictDeps
Date: Fri, 06 May 2022 14:22:28 +0000
Message-ID: <171823.rc866879385@nixpkgs.nixlore.dev>
In-Reply-To: <171823.patch.0bf838dc6eab@nixpkgs.nixlore.dev>
References: <171823@nixpkgs.nixlore.dev> <171823.patch.0bf838dc6eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171823#discussion_r866879385
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/dgsh/default.nix b/pkgs/shells/dgsh/default.nix
> @@ -41,5 +41,8 @@ stdenv.mkDerivation {
>      license = with licenses; asl20;
>      maintainers = with maintainers; [ vrthra ];
>      platforms = with platforms; all;
> +    # lib/freadseek.c:68:3: error: #error "Please port gnulib freadseek.c to your platform! Look at the definition of getc, getc_unlocked on your >
> +    # 68 |  #error "Please port gnulib freadseek.c to your platform! Look at the definition of getc, getc_unlocked on your system, then report >
> +    broken = true; # marked 06-05-2022

```suggestion
    broken = true; # marked 2022-05-06
```
