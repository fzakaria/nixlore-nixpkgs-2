From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: add zstd support
Date: Thu, 20 Apr 2023 13:13:22 +0000
Message-ID: <226240.rc1172570221@nixpkgs.nixlore.dev>
In-Reply-To: <226240.patch.3108b2603493@nixpkgs.nixlore.dev>
References: <226240@nixpkgs.nixlore.dev> <226240.patch.3108b2603493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226240#discussion_r1172570221
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
> @@ -10,6 +10,7 @@
>  , qttools
>  , qtsvg
>  , zlib
> +, zstdSupport ? true, zstd

i don't think the option is necessary or useful
