From: "facepunch01" <facepunch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-bridge: fix roon bridge service breakage
Date: Mon, 12 Dec 2022 19:24:55 +0000
Message-ID: <205677.rc1046287675@nixpkgs.nixlore.dev>
In-Reply-To: <205677.rc1046030695@nixpkgs.nixlore.dev>
References: <205677@nixpkgs.nixlore.dev> <205677.rc1046030695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205677#discussion_r1046287675
X-GitHub-Login: facepunch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-bridge/default.nix b/pkgs/servers/roon-bridge/default.nix
> @@ -1,4 +1,5 @@
> -{ alsa-lib
> +{ callPackage

I was looking at a another package and misunderstood sorry about the callpackage
