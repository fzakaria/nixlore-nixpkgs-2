From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-moduls: clarify future of vend tool
Date: Mon, 02 Nov 2020 06:10:45 +0000
Message-ID: <102426.rc515756951@nixpkgs.nixlore.dev>
In-Reply-To: <102426.rc515747024@nixpkgs.nixlore.dev>
References: <102426@nixpkgs.nixlore.dev> <102426.rc515747024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102426#discussion_r515756951
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -22,6 +22,7 @@
>  , deleteVendor ? false
>  # Whether to run the vend tool to regenerate the vendor directory.
>  # This is useful if any dependency contain C files.
> +# TODO: adapt to https://github.com/go-modules-by-example/index/blob/master/012_modvendor/README.md

> You mean this https://github.com/rogpeppe/godeps ?

https://github.com/NixOS/nixpkgs/blob/5819bca301c78df2d05d69f76c259d41f74972e3/doc/languages-frameworks/go.xml#L113
