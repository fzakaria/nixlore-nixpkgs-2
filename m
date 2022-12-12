From: "facepunch01" <facepunch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-bridge: fix roon bridge service breakage
Date: Mon, 12 Dec 2022 19:26:30 +0000
Message-ID: <205677.rc1046289589@nixpkgs.nixlore.dev>
In-Reply-To: <205677.rc1046035130@nixpkgs.nixlore.dev>
References: <205677@nixpkgs.nixlore.dev> <205677.rc1046035130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205677#discussion_r1046289589
X-GitHub-Login: facepunch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-bridge/default.nix b/pkgs/servers/roon-bridge/default.nix
> @@ -56,10 +57,6 @@ stdenv.mkDerivation {
>        mkdir -p $out
>        mv * $out
>  
> -      rm $out/check.sh
> -      rm $out/start.sh
> -      rm $out/VERSION

thanks for the input I will get on that when I get home and open another pull request with a fixed setup
