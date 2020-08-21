From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkrom: init at 1.0.1
Date: Fri, 21 Aug 2020 03:03:36 +0000
Message-ID: <95842.rc474382360@nixpkgs.nixlore.dev>
In-Reply-To: <95842.rc474191342@nixpkgs.nixlore.dev>
References: <95842@nixpkgs.nixlore.dev> <95842.rc474191342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95842#discussion_r474382360
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/mkrom/default.nix b/pkgs/development/tools/misc/mkrom/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "mkrom";
> +    rev = version;
> +    sha256 = "0smilzkpf4v4w5lbx4jaah8hr24110makxjy3j92qb404pxcb5r1";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ asciidoc libxslt.bin ];

Yes, `libxslt.bin` seems to be necessary.
