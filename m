From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs: 1.6.23 -> 1.6.24, mark broken due to EOL
Date: Wed, 01 Jul 2020 14:44:54 +0000
Message-ID: <91938.rc448414490@nixpkgs.nixlore.dev>
In-Reply-To: <91938.patch.b3c794d610b9@nixpkgs.nixlore.dev>
References: <91938@nixpkgs.nixlore.dev> <91938.patch.b3c794d610b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91938#discussion_r448414490
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.6/default.nix b/pkgs/servers/openafs/1.6/default.nix
> @@ -85,5 +85,6 @@ stdenv.mkDerivation {
>      license = licenses.ipl10;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.maggesi maintainers.spacefrogg ];
> +    broken = true;

Maybe add a comment on why this is marked as broken here?
