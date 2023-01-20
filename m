From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 20 Jan 2023 23:04:06 +0000
Message-ID: <209733.rc1083122537@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1083122537
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    qtlocation
> +    qtserialport
> +    qttools
> +    qtbase
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace doc/docbook_man.debian.xsl \

This should also be done for `doc/docbook_man.macports.xsl`.
