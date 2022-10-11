From: "nepet" <nepet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.12.0 -> 0.12.1
Date: Tue, 11 Oct 2022 08:56:10 +0000
Message-ID: <195474.rc992038942@nixpkgs.nixlore.dev>
In-Reply-To: <195474.rc992025457@nixpkgs.nixlore.dev>
References: <195474@nixpkgs.nixlore.dev> <195474.rc992025457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195474#discussion_r992038942
X-GitHub-Login: nepet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
> @@ -7,6 +7,7 @@
>  , automake
>  , gettext
>  , libtool
> +, lowdown

Done! Just for a better understanding: Why could I build the package locally without `lowdown` in the `buildInputs`?
