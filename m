From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: init at 2022.1228.0
Date: Thu, 29 Dec 2022 14:32:01 +0000
Message-ID: <208236.rc1058985390@nixpkgs.nixlore.dev>
In-Reply-To: <208236.rc1058980079@nixpkgs.nixlore.dev>
References: <208236@nixpkgs.nixlore.dev> <208236.rc1058980079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208236#discussion_r1058985390
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer-bin/default.nix b/pkgs/games/osu-lazer-bin/default.nix
> @@ -0,0 +1,35 @@
> +{ appimageTools, lib, fetchurl }:
> +
> +appimageTools.wrapType2 rec {
> +  pname = "osu-lazer-bin";
> +  version = "2022.1228.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ppy/osu/releases/download/2022.1228.0/osu.AppImage";

done in 50dbb3001c3fa43e351e717b2b7c4e23c1363149
