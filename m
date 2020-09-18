From: "titouanco" <titouanco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazygit: 0.22.1 -> 0.22.8
Date: Fri, 18 Sep 2020 17:57:44 +0000
Message-ID: <98213.rc491106591@nixpkgs.nixlore.dev>
In-Reply-To: <98213.rc491072604@nixpkgs.nixlore.dev>
References: <98213@nixpkgs.nixlore.dev> <98213.rc491072604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98213#discussion_r491106591
X-GitHub-Login: titouanco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lazygit/default.nix b/pkgs/development/tools/lazygit/default.nix
> @@ -15,6 +11,11 @@ buildGoPackage rec {
>      sha256 = "1jq093nsfh7xqvsjvaad9wvqd3rjrpyp5fl8qxwbhaj3sxx19v7g";
>    };
>  
> +  vendorSha256 = null;

Should be, the lazygit project has a `vendor` directory so according to [this comment](https://github.com/NixOS/nixpkgs/blob/93fd4b5c6c7875188390da8a336cca41d55ecb06/pkgs/development/go-modules/generic/default.nix#L18) it should be OK
