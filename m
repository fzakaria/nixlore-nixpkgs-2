From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: 1.2.0 -> 1.5.0
Date: Fri, 25 Nov 2022 11:11:16 +0000
Message-ID: <202613.rc1032320892@nixpkgs.nixlore.dev>
In-Reply-To: <202613.patch.4768e6308833@nixpkgs.nixlore.dev>
References: <202613@nixpkgs.nixlore.dev> <202613.patch.4768e6308833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202613#discussion_r1032320892
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -33,6 +29,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      zeromq
>      cppzmq
> +    spdlog
>    ];

All of those are basically noops since UrsaDB links against bundled libraries :thinking: 
It seems like removing those doesn't make any difference.
