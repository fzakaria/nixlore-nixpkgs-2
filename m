From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: init at 0.8.1
Date: Mon, 05 Oct 2020 05:49:55 +0000
Message-ID: <98307.rc499357253@nixpkgs.nixlore.dev>
In-Reply-To: <98307.patch.61a1ffbcb2c3@nixpkgs.nixlore.dev>
References: <98307@nixpkgs.nixlore.dev> <98307.patch.61a1ffbcb2c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98307#discussion_r499357253
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libavif/default.nix b/pkgs/development/libraries/libavif/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "Friendly, portable C implementation of the AV1 Image File Format";
> +    longDescription = ''
> +      This library aims to be a friendly, portable C implementation of the AV1 Image File Format, as described here: aomediacodec.github.io/av1-avif
> +
> +      It is a work-in-progress, but can already encode and decode all AOM supported YUV formats and bit depths (with alpha).
> +    '';
> +    homepage    = "https://github.com/AOMediaCodec/libavif";
> +    changelog   = "https://github.com/AOMediaCodec/libavif/releases/tag/v${version}";

Maybe: `changelog   = "https://github.com/AOMediaCodec/libavif/blob/v${version}/CHANGELOG.md";`
