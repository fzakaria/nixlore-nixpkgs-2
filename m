From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goreleaser: init at 0.145.0
Date: Sat, 24 Oct 2020 00:52:49 +0000
Message-ID: <101049.rc511218272@nixpkgs.nixlore.dev>
In-Reply-To: <101049.rc511172473@nixpkgs.nixlore.dev>
References: <101049@nixpkgs.nixlore.dev> <101049.rc511172473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101049#discussion_r511218272
X-GitHub-Login: sarcasticadmin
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

@endocrimes added you 🙂
