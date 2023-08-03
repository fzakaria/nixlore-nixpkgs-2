From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.10.8 -> 1.11.0
Date: Thu, 03 Aug 2023 20:35:57 +0000
Message-ID: <246952.rc1283692149@nixpkgs.nixlore.dev>
In-Reply-To: <246952.patch.a882b4a3f751@nixpkgs.nixlore.dev>
References: <246952@nixpkgs.nixlore.dev> <246952.patch.a882b4a3f751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246952#discussion_r1283692149
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://github.com/Foundry376/Mailspring/releases/download/${version}/mailspring-${version}-amd64.deb";
> -    sha256 = "sha256-aAqkltVxIlGwRVGM+1QkrVgfnitl+D3Xb0qi0o8ow+Q=";
> +    hash = "sha256-aAqkltVxIlGwRVGM+1QkrVgfnitl+D3Xb0qi0o8ow+Q=";

squash this into the previous commit
