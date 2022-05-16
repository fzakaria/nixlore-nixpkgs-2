From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.types.functionTo` type merging and docs
Date: Mon, 16 May 2022 20:56:12 +0000
Message-ID: <172813.rc874150104@nixpkgs.nixlore.dev>
In-Reply-To: <172813.rc873891140@nixpkgs.nixlore.dev>
References: <172813@nixpkgs.nixlore.dev> <172813.rc873891140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172813#discussion_r874150104
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
> @@ -20,7 +20,19 @@
> [...]
> +                '&lt;', '_'),
> +                ' ', '_'),
> +                '>', '_'),
> +                '[', '_'),
> +                ']', '_'),
> +                ':', '_')
> +              )
> +          " />

Applied and checked some ids: :heavy_check_mark:
