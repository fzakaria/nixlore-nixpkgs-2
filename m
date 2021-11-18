From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.onebuddy: init at 2021-04-01
Date: Thu, 18 Nov 2021 01:40:37 +0000
Message-ID: <146450.rc751816994@nixpkgs.nixlore.dev>
In-Reply-To: <146450.patch.e02165b6d39f@nixpkgs.nixlore.dev>
References: <146450@nixpkgs.nixlore.dev> <146450.patch.e02165b6d39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146450#discussion_r751816994
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -7163,7 +7175,7 @@ final: prev:
>        owner = "flazz";
>        repo = "vim-colorschemes";
>        rev = "fd8f122cef604330c96a6a6e434682dbdfb878c9";
> -      sha256 = "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";
> +      sha256 = "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5";

This causes a hash mismatch, also see as https://github.com/NixOS/nixpkgs/pull/145640#issuecomment-971126083
somehow this is the exact same hash, is there something wrong with the update script?

cc @dotlambda @lovesegfault @chuahou from the previous conversations
