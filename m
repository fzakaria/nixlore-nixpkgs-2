From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Sun, 14 Jun 2020 10:17:06 +0000
Message-ID: <89453.rc439813898@nixpkgs.nixlore.dev>
In-Reply-To: <89453.rc439186851@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.rc439186851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r439813898
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -20,6 +20,9 @@
>  , vendorSha256 ? null
>  # Whether to delete the vendor folder supplied with the source.
>  , deleteVendor ? false
> +# Whether to run the vend tool to regenerate the vendor directory.
> +# This is useful if any dependency contain C files.
> +, runVend ? false

We had this before https://github.com/NixOS/nixpkgs/pull/89453#discussion_r435156648 I was asking about something more descriptive without having a better idea. If you got a better name, go for it.
