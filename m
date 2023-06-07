From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 0.7.3 -> 0.8.0
Date: Wed, 07 Jun 2023 11:01:54 +0000
Message-ID: <235855.rc1221391278@nixpkgs.nixlore.dev>
In-Reply-To: <235855.rc1219835246@nixpkgs.nixlore.dev>
References: <235855@nixpkgs.nixlore.dev> <235855.rc1219835246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235855#discussion_r1221391278
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -5,47 +5,31 @@
> [...]
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "soywod";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "HmH4qL70ii8rS8OeUnUxsy9/wMx+f2SBd1AyRqlfKfc=";
> +    sha256 = "kK/F3Geiuz0CgGSE0sCOfSZjg9gEPLyUEilzb+SdIM8=";

Just by curiosity, what does it change? I see a lot of derivations with `sha256`.

Done :heavy_check_mark:
