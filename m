From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-protocols: init at unstable-2021-11-01
Date: Thu, 25 Nov 2021 19:59:54 +0000
Message-ID: <147296.rc757108162@nixpkgs.nixlore.dev>
In-Reply-To: <147296.patch.3664cbde798a@nixpkgs.nixlore.dev>
References: <147296@nixpkgs.nixlore.dev> <147296.patch.3664cbde798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147296#discussion_r757108162
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/protocols.nix b/pkgs/development/libraries/wlroots/protocols.nix
> @@ -0,0 +1,38 @@
> [...]
> +    domain = "gitlab.freedesktop.org";
> +    owner = "wlroots";
> +    repo = "wlr-protocols";
> +    rev = "${rev}";
> +    sha256 = "1vw8b10d1pwsj6f4sr3imvwsy55d3435sp068sj4hdszkxc6axsr";
> +  };
> +
> +  depsBuildBuild = [ pkg-config ];

this is only needed in depsBuildBuild when meson is used otherwise it only goes in nativeBuildInputs
