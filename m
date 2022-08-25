From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8812au: 5.9.3.2.20210427 -> 5.15.6.20210629
Date: Thu, 25 Aug 2022 12:57:04 +0000
Message-ID: <182177.rc954933855@nixpkgs.nixlore.dev>
In-Reply-To: <182177.patch.a457ddf7f0c3@nixpkgs.nixlore.dev>
References: <182177@nixpkgs.nixlore.dev> <182177.patch.a457ddf7f0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182177#discussion_r954933855
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
> @@ -2,19 +2,17 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "rtl8812au";
> -  version = "${kernel.version}-5.9.3.2.20210427";
> +  version = "${kernel.version}-5.13.6.20210629";

```suggestion
  version = "${kernel.version}-unstable-2022-08-22";
```
