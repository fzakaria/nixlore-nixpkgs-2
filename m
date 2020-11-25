From: "mandrean" <mandrean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svtplay-dl: 2.7 -> 2.8
Date: Wed, 25 Nov 2020 09:19:15 +0000
Message-ID: <104777.rc530218391@nixpkgs.nixlore.dev>
In-Reply-To: <104777.rc529687077@nixpkgs.nixlore.dev>
References: <104777@nixpkgs.nixlore.dev> <104777.rc529687077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104777#discussion_r530218391
X-GitHub-Login: mandrean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -43,9 +43,10 @@ in stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      homepage = "https://github.com/spaam/svtplay-dl";
> -    description = "Command-line tool to download videos from svtplay.se and other sites";
> +    description =
> +      "Command-line tool to download videos from svtplay.se and other sites";

FYI, this was actually introduced by `nixfmt`!
