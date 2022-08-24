From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 00:18:24 +0000
Message-ID: <188035.rc953206595@nixpkgs.nixlore.dev>
In-Reply-To: <188035.rc953075136@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.rc953075136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953206595
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/generic.nix b/pkgs/development/tools/gomod2nix/generic.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  allowGoReference = true;
> +
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles ];
> +
> +  passthru = builder;

This is just aliasing the `builder` attrset as passthru, it's totally intended.
