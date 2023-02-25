From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: update from 3.22 to 3.24
Date: Sat, 25 Feb 2023 17:40:13 +0000
Message-ID: <208725.rc1117954178@nixpkgs.nixlore.dev>
In-Reply-To: <208725.rc1117953697@nixpkgs.nixlore.dev>
References: <208725@nixpkgs.nixlore.dev> <208725.rc1117953697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208725#discussion_r1117954178
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -2,22 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "procmail";
> -  version = "3.22";
> +  version = "3.24";
>  
>    src = fetchurl {

No particular reason. Just an oversight I guess.
