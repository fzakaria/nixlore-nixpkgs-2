From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 06:53:09 +0000
Message-ID: <225274.rc1162373504@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161959944@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161959944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1162373504
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +              stdenv.cc.cc.lib # for libstdc++
> +              zlib
> +              icu
> +              openssl
> +              libgdiplus
> +              curl
> +              sqlite
> +            ];

Done, let me know if that’s not short enough now.
