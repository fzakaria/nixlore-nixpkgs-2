From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix versions starting with 'v'
Date: Mon, 28 Feb 2022 13:31:11 +0000
Message-ID: <162205.rc815889644@nixpkgs.nixlore.dev>
In-Reply-To: <162205.rc815837524@nixpkgs.nixlore.dev>
References: <162205@nixpkgs.nixlore.dev> <162205.rc815837524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162205#discussion_r815889644
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packet/default.nix b/pkgs/development/tools/packet/default.nix
> @@ -3,12 +3,12 @@
> [...]
>  buildGoPackage rec {
>    pname = "packet";
> -  version = "v2.2.2";
> +  version = "2.2.2";
>  
>    goPackagePath = "github.com/ebsarr/packet";
>  
>    src = fetchgit {

sorry I did not apply the changes yet :see_no_evil:
