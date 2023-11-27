From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add network library with IPv4 conversion functions.
Date: Mon, 27 Nov 2023 12:58:53 +0000
Message-ID: <258250.rc1406123768@nixpkgs.nixlore.dev>
In-Reply-To: <258250.rc1402830051@nixpkgs.nixlore.dev>
References: <258250@nixpkgs.nixlore.dev> <258250.rc1402830051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258250#discussion_r1406123768
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network.nix b/lib/network.nix
> @@ -0,0 +1,317 @@
> [...]
> +
> +  Type: cidrToBitMask :: String -> Int
> +
> +  Examples:
> +    cidrToBitMask "192.168.70.9/15"
> +    => 15
> +  */
> +  cidrToBitMask = cidr: let

Not very. Prefix length is better. I think it's same in both ipv4 and ipv6, no?
