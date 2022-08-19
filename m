From: "zombiezen" <zombiezen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghz: init at 0.109.0
Date: Fri, 19 Aug 2022 15:52:16 +0000
Message-ID: <183514.rc950340082@nixpkgs.nixlore.dev>
In-Reply-To: <183514.rc932990695@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev> <183514.rc932990695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514#discussion_r950340082
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bojand";
> +    repo = "ghz";
> +    rev = "v${version}";
> +    sha256 = "sha256-5l2PeN+VxTaORAkmAfI9TCGd4W6y8BFs/eY4T9nYJuc=";
> +  };
> +  proxyVendor = true;

Removed.
