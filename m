From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-patchrom: init at 1.1.3
Date: Fri, 02 Oct 2020 14:03:30 +0000
Message-ID: <99274.rc498841927@nixpkgs.nixlore.dev>
In-Reply-To: <99274.patch.fd18f7bbd718@nixpkgs.nixlore.dev>
References: <99274@nixpkgs.nixlore.dev> <99274.patch.fd18f7bbd718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99274#discussion_r498841927
X-GitHub-Login: doronbehar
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

asciidoc and docbook likely belong to native. Does `libxslt` (without `.bin`) doesn't work?
