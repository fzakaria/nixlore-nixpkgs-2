From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nspr: 4.33 -> 4.34
Date: Thu, 26 May 2022 16:07:09 +0000
Message-ID: <174756.rc882838434@nixpkgs.nixlore.dev>
In-Reply-To: <174756.patch.e71288ffe589@nixpkgs.nixlore.dev>
References: <174756@nixpkgs.nixlore.dev> <174756.patch.e71288ffe589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174756#discussion_r882838434
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nspr/default.nix b/pkgs/development/libraries/nspr/default.nix
> @@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Reference/NSPR_functions";
>      description = "Netscape Portable Runtime, a platform-neutral API for system-level and libc-like functions";
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ ajs124 ];

```suggestion
    maintainers = with maintainers; [ ajs124 hexa ];
```

Might as well. :shrug:
