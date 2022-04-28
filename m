From: "notusknot" <notusknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.zk-nvim: init at 2022-3-15
Date: Thu, 28 Apr 2022 00:07:52 +0000
Message-ID: <164343.rc860333861@nixpkgs.nixlore.dev>
In-Reply-To: <164343.rc859912693@nixpkgs.nixlore.dev>
References: <164343@nixpkgs.nixlore.dev> <164343.rc859912693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164343#discussion_r860333861
X-GitHub-Login: notusknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -12026,16 +12026,40 @@ final: prev:
> [...]
> +    src = fetchFromGitHub {
> +      owner = "mickael-menu";
> +      repo = "zk-nvim";
> +      rev = "d705faa82da042e7a75f7d244afd27c2d8f20830";
> +      sha256 = "0kgk9aa85bry9f6njff53z4gy62h2m57bcjwarkls8rd6gq92szz";
> +    };
> +    meta.homepage = "https://github.com/mickael-menu/zk-nvim/";
> +  };

Fixed
