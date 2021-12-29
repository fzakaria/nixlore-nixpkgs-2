From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix homepages with permanent redirect to https
Date: Wed, 29 Dec 2021 15:23:27 +0000
Message-ID: <152591.rc776377604@nixpkgs.nixlore.dev>
In-Reply-To: <152591.patch.39a0a70d290c@nixpkgs.nixlore.dev>
References: <152591@nixpkgs.nixlore.dev> <152591.patch.39a0a70d290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152591#discussion_r776377604
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/blockhash/default.nix b/pkgs/tools/graphics/blockhash/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>  
>    meta = with lib; {
> -    homepage = "http://blockhash.io/";
> +    homepage = "https://blockhash.io/";

I saw "BlockHash.io is for sale" :smile:
