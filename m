From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8812au: 5.9.3.2.20210427 -> 5.15.6.20210629
Date: Thu, 25 Aug 2022 12:55:53 +0000
Message-ID: <182177.rc954932560@nixpkgs.nixlore.dev>
In-Reply-To: <182177.patch.a457ddf7f0c3@nixpkgs.nixlore.dev>
References: <182177@nixpkgs.nixlore.dev> <182177.patch.a457ddf7f0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182177#discussion_r954932560
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
> @@ -2,19 +2,17 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "gordboy";
> -    repo = "rtl8812au-5.9.3.2";
> -    rev = "6ef5d8fcdb0b94b7490a9a38353877708fca2cd4";
> -    sha256 = "sha256-czExf4z0nf7XEJ1YnRSB3CrGV6NTmUKDiZjLmrh6Hwo=";
> +    owner = "morrownr";
> +    repo = "8812au-20210629";
> +    rev = "7de980d325ff7a40a67866bb6cf294f327e36fa2";

```suggestion
    rev = "7aa0e0c74551b4e4f319f4b54e00ccbfe588b7ce";
```
