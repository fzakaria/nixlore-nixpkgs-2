From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghz: init at 0.109.0
Date: Sat, 30 Jul 2022 08:31:31 +0000
Message-ID: <183514.rc933772668@nixpkgs.nixlore.dev>
In-Reply-To: <183514.rc932990695@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev> <183514.rc932990695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514#discussion_r933772668
X-GitHub-Login: azahi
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

If it builds without `proxyVendor`, it shouldn't be enabled.
