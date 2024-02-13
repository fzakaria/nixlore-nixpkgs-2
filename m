From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] softether: update (including multiple security fix), multple module bug fixes, optional regional-lockout removing patch
Date: Tue, 13 Feb 2024 10:03:33 +0000
Message-ID: <248287.rc1487526103@nixpkgs.nixlore.dev>
In-Reply-To: <248287.patch.f4fb7309a4b4@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev> <248287.patch.f4fb7309a4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287#discussion_r1487526103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
> @@ -1,15 +1,17 @@
> [...]
>  , dataDir ? "/var/lib/softether" }:
>  
>  stdenv.mkDerivation rec {
>    pname = "softether";
> -  version = "4.38";
> -  build = "9760";
> +  version = "4.42";
> +  build = "9798";

Maybe it would be easier and more correct if the version would be 4.42-9798? If we also add -rtm to the end I think we can avoid the custom update script entirely.
