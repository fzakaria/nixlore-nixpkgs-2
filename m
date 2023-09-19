From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.ena: bump 2.8.9 -> 2.9.1, set priority.
Date: Tue, 19 Sep 2023 05:09:57 +0000
Message-ID: <255995.rc1329582369@nixpkgs.nixlore.dev>
In-Reply-To: <255995.patch.84860b3edec0@nixpkgs.nixlore.dev>
References: <255995@nixpkgs.nixlore.dev> <255995.patch.84860b3edec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255995#discussion_r1329582369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ eelco sielicki ];
>      platforms = platforms.linux;
> +    priority = -1;

Why is that?
