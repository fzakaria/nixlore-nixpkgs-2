From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcpflow: broaden platforms
Date: Sat, 14 Jan 2023 01:51:06 +0000
Message-ID: <210513.rc1070192662@nixpkgs.nixlore.dev>
In-Reply-To: <210513.patch.f59b2fbc630f@nixpkgs.nixlore.dev>
References: <210513@nixpkgs.nixlore.dev> <210513.patch.f59b2fbc630f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210513#discussion_r1070192662
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcpflow/default.nix b/pkgs/tools/networking/tcpflow/default.nix
> @@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
>      inherit (src.meta) homepage;
>      license     = licenses.gpl3;
>      maintainers = with maintainers; [ raskin obadz ];
> -    platforms   = platforms.linux;
> +    platforms   = platforms.linux ++ [ "aarch64-darwin" ];

```suggestion
    platforms   = platforms.unix;
```
