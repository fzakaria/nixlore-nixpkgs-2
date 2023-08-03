From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.10.8 -> 1.11.0
Date: Thu, 03 Aug 2023 19:18:58 +0000
Message-ID: <246952.rc1283621875@nixpkgs.nixlore.dev>
In-Reply-To: <246952.patch.a882b4a3f751@nixpkgs.nixlore.dev>
References: <246952@nixpkgs.nixlore.dev> <246952.patch.a882b4a3f751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246952#discussion_r1283621875
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -22,11 +22,11 @@
> [...]
>    pname = "mailspring";
> -  version = "1.10.8";
> +  version = "1.11.0";
>  
>    src = fetchurl {
>      url = "https://github.com/Foundry376/Mailspring/releases/download/${version}/mailspring-${version}-amd64.deb";
> -    sha256 = "sha256-aXpPn6tpSOwWL/34qlpJ+on/H+X7303J1jwvwcVOTNs=";
> +    sha256 = "sha256-aAqkltVxIlGwRVGM+1QkrVgfnitl+D3Xb0qi0o8ow+Q=";

```suggestion
    hash = "sha256-aAqkltVxIlGwRVGM+1QkrVgfnitl+D3Xb0qi0o8ow+Q=";
```
