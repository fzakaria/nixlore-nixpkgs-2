From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 12:17:31 +0000
Message-ID: <153987.rc780663740@nixpkgs.nixlore.dev>
In-Reply-To: <153987.patch.7d988867ffbd@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.patch.7d988867ffbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780663740
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mtr-exporter/default.nix b/pkgs/tools/networking/mtr-exporter/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "mtr-exporter";
> +    rev = "ab0b97a987c000ebf526691a6a84fbc5890bd632";
> +    sha256 = "0715az97ipn36b35h6ys1jqhlcl8w6w0qzg7rnbgj4fraip2nfdg";
> +  };
> +
> +  vendorSha256 = "0njn0ac7j3lv8ax6jc3bg3hh96a42jal212qk6zxrd46nb5l1rj8";
> +
> +  patches = [ ./fix-handle-MTR-JSON-format-changes.patch ];

since it's already posted in a pull request you could also get the patch from there using `fetchurl`.
