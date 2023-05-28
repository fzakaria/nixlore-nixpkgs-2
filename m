From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ndn: init at 0.3-3
Date: Sun, 28 May 2023 11:22:19 +0000
Message-ID: <234582.rc1208515191@nixpkgs.nixlore.dev>
In-Reply-To: <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
References: <234582@nixpkgs.nixlore.dev> <234582.patch.8bfc55497106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234582#discussion_r1208515191
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ndn/default.nix b/pkgs/development/python-modules/python-ndn/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-+kWhUNu65yQMHP4m/86j0XqrZGrvtkYOLeLKXjzRhpY=";
> +  };
> +
> +  disabled = pythonOlder "3.8";

It seems that the upstream requires 3.9 or higher.
https://github.com/named-data/python-ndn/blob/1725b13d4c34afe1dca6615b6338bb3edb846c88/setup.cfg#L37
