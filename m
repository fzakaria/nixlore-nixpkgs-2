From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Mon, 01 Mar 2021 05:05:19 +0000
Message-ID: <114523.rc584448280@nixpkgs.nixlore.dev>
In-Reply-To: <114523.patch.594b21479632@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.patch.594b21479632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584448280
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    texinfo
> +  ] ++ lib.optional guiSupport makeWrapper;
> +
> +  buildInputs = [ boehmgc readline ]
> +  ++ lib.optional guiSupport tk
> +  ++ lib.optional miSupport json_c
> +  ++ lib.optional nbdSupport nbd
> +  ++ lib.optional textStylingSupport gettext

Just out of curiousity: did it run by calling gettext? AFAIR it requires libtextstyle.
