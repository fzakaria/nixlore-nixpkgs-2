From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: init at 0.8.1
Date: Mon, 05 Oct 2020 05:53:31 +0000
Message-ID: <98307.rc499358141@nixpkgs.nixlore.dev>
In-Reply-To: <98307.patch.61a1ffbcb2c3@nixpkgs.nixlore.dev>
References: <98307@nixpkgs.nixlore.dev> <98307.patch.61a1ffbcb2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98307#discussion_r499358141
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +      It is a work-in-progress, but can already encode and decode all AOM supported YUV formats and bit depths (with alpha).
> +    '';
> +    homepage    = "https://github.com/AOMediaCodec/libavif";
> +    changelog   = "https://github.com/AOMediaCodec/libavif/releases/tag/v${version}";
> +    maintainers = with maintainers; [ mkg20001 ];
> +    platforms   = platforms.all;
> +    license     = licenses.mit;

This should be `licenses.bsd2`.
