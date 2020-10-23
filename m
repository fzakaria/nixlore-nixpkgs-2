From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goreleaser: init at 0.145.0
Date: Fri, 23 Oct 2020 21:55:20 +0000
Message-ID: <101049.rc511172473@nixpkgs.nixlore.dev>
In-Reply-To: <101049.patch.0e195e526216@nixpkgs.nixlore.dev>
References: <101049@nixpkgs.nixlore.dev> <101049.patch.0e195e526216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101049#discussion_r511172473
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Deliver Go binaries as fast and easily as possible";
> +    homepage = "https://goreleaser.com";
> +    maintainers = with maintainers; [ c0deaddict sarcasticadmin ];

Happy to also be a maintainer of this - I use it too, but didn't think other nix folks would be.
