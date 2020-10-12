From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bees: 0.6.2 -> 0.6.3
Date: Mon, 12 Oct 2020 19:53:32 +0000
Message-ID: <100257.rc503501531@nixpkgs.nixlore.dev>
In-Reply-To: <100257.patch.104322f04d31@nixpkgs.nixlore.dev>
References: <100257@nixpkgs.nixlore.dev> <100257.patch.104322f04d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100257#discussion_r503501531
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
> @@ -58,7 +55,7 @@ let
>  
>  in
>  
> -runCommand "bees-service-${version}" {

Hm, I wonder what the point of this was. This would explain why it was outside of stdenv.mkDerivation.
