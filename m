From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.musescore-downloader: use buildNpmPackage
Date: Mon, 28 Aug 2023 14:35:44 +0000
Message-ID: <250250.rc1307513133@nixpkgs.nixlore.dev>
In-Reply-To: <250250.rc1307488607@nixpkgs.nixlore.dev>
References: <250250@nixpkgs.nixlore.dev> <250250.rc1307488607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250250#discussion_r1307513133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/dl-librescore/default.nix b/pkgs/tools/audio/dl-librescore/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-yXreyQiIKmZEw2HcpnCW4TxCTHzdq+KuPSlFPFZy2oU=";
> +  };
> +
> +  npmDepsHash = "sha256-qKu7xViApKg/4EubS4tsZEtNoW62rpC4e6xmBugSkek=";
> +
> +  postPatch = ''
> +    # https://github.com/LibreScore/dl-librescore/pull/32

I don't like the former because it makes things confusing if multiple things are done in `postPatch`.
