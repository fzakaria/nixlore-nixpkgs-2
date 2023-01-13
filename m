From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 18:05:54 +0000
Message-ID: <209733.rc1069794933@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1069712343@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1069712343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069794933
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  meta = {
> +    lib.description = "A codeplug programming tool for DMR radios";
> +    lib.homepage = "https://dm3mat.darc.de/qdmr/";
> +    lib.license = lib.licenses.gpl3;
> +    lib.maintainers = [ lib.maintainers.janik ];
> +    lib.mainProgram = "qdmr";

Exactly. https://github.com/hmatuschek/qdmr/blob/master/LICENSE#L572 and https://github.com/hmatuschek/qdmr/blob/9c9eb5d1e7a8b382eba9a1edaedc36a403221240/README.md#license "either version 3 of the License, or (at your option) any later version" hence `Plus`.
