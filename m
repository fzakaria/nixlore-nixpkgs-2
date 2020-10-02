From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-patchrom: init at 1.1.3
Date: Fri, 02 Oct 2020 14:48:13 +0000
Message-ID: <99274.rc498868864@nixpkgs.nixlore.dev>
In-Reply-To: <99274.rc498841927@nixpkgs.nixlore.dev>
References: <99274@nixpkgs.nixlore.dev> <99274.rc498841927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99274#discussion_r498868864
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/patchrom/default.nix b/pkgs/development/tools/knightos/patchrom/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "patchrom";
> +    rev = version;
> +    sha256 = "0yc4q7n3k7k6rx3cxq5ddd5r0la8gw1287a74kql6gwkxjq0jmcv";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ asciidoc libxslt.bin docbook_xsl ];

Thanks for the review, yeah without the `.bin` part it works.
