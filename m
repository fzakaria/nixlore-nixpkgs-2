From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-genkfs: init at 1.3.2
Date: Tue, 27 Oct 2020 16:06:24 +0000
Message-ID: <99283.rc512824932@nixpkgs.nixlore.dev>
In-Reply-To: <99283.rc506657765@nixpkgs.nixlore.dev>
References: <99283@nixpkgs.nixlore.dev> <99283.rc506657765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99283#discussion_r512824932
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/genkfs/default.nix b/pkgs/development/tools/knightos/genkfs/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "genkfs";
> +    rev = version;
> +    sha256 = "0f50idd2bb73b05qjmwlirjnhr1bp43zhrgy6z949ab9a7hgaydp";
> +  };
> +
> +  nativeBuildInputs = [ cmake gcc ];
> +
> +  buildInputs = [ asciidoc libxslt.bin ];

It seems that `asciidoc-full` is a much heavier dependency than `asciidoc`, can't we use `asciidoc + libxslt` instead?
