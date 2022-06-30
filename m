From: "wpcarro" <wpcarro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: prefer verbose output when NIX_DEBUG set
Date: Thu, 30 Jun 2022 06:10:28 +0000
Message-ID: <174557.rc910642189@nixpkgs.nixlore.dev>
In-Reply-To: <174557.rc908890333@nixpkgs.nixlore.dev>
References: <174557@nixpkgs.nixlore.dev> <174557.rc908890333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174557#discussion_r910642189
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -19,6 +19,9 @@
>  # path to go.mod and go.sum directory
>  , modRoot ? "./"
>  
> +# Flags forwarded to the `go mod` call site.
> +, goModFlags ? []

thanks - updated
