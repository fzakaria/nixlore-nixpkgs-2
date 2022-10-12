From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: fix build on darwin
Date: Wed, 12 Oct 2022 19:05:26 +0000
Message-ID: <195216.rc993806511@nixpkgs.nixlore.dev>
In-Reply-To: <195216.rc993795165@nixpkgs.nixlore.dev>
References: <195216@nixpkgs.nixlore.dev> <195216.rc993795165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195216#discussion_r993806511
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libe57format/default.nix b/pkgs/development/libraries/libe57format/default.nix
> @@ -65,5 +65,6 @@ stdenv.mkDerivation rec {
>      license = licenses.boost;
>      maintainers = with maintainers; [ chpatrick nh2 ];
>      platforms = platforms.linux; # because of the .so buiding in `postInstall` above
> +    broken = !stdenv.isLinux;

Done.
