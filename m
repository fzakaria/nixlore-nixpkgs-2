From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Thu, 05 May 2022 20:19:42 +0000
Message-ID: <112682.rc866282809@nixpkgs.nixlore.dev>
In-Reply-To: <112682.patch.cd7e4a1b3285@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.patch.cd7e4a1b3285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r866282809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/upterm/default.nix b/pkgs/tools/misc/upterm/default.nix
> @@ -29,6 +29,8 @@ buildGoModule rec {
>  
>    doCheck = true;
>  
> +  passthru.tests = { inherit (nixosTests) uptermd; };

You do need to actually accept nixosTests in the argument list.
