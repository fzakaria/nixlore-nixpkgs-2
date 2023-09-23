From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: support cross compiling
Date: Sat, 23 Sep 2023 06:03:29 +0000
Message-ID: <224306.rc1334928675@nixpkgs.nixlore.dev>
In-Reply-To: <224306.patch.6daf525c9d39@nixpkgs.nixlore.dev>
References: <224306@nixpkgs.nixlore.dev> <224306.patch.6daf525c9d39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224306#discussion_r1334928675
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
> @@ -29,4 +56,7 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ ratsclub ];
>      platforms = platforms.all;
>    };
> +
> +  # Expose quick-lint-js-build-tools to nix repl as quick-lint-js.build-tools.
> +  build-tools = quick-lint-js-build-tools;

should be in `passthru`
