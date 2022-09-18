From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grb unstable init, vul 2020-02-15 -> 2022-07-02
Date: Sun, 18 Sep 2022 02:04:37 +0000
Message-ID: <189873.rc973648853@nixpkgs.nixlore.dev>
In-Reply-To: <189873.patch.4052994ad8f4@nixpkgs.nixlore.dev>
References: <189873@nixpkgs.nixlore.dev> <189873.patch.4052994ad8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189873#discussion_r973648853
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation {
>      description = "The Bible, King James Version";
>      homepage = "https://github.com/bontibon/kjv";
>      license = licenses.unlicense;
> -    maintainers = with maintainers; [ jtobin ];
> +    maintainers = with maintainers; [ jtobin cafkafk ];

Reword the commit as standard:

`kjv: add cafkafk as maintainer`
