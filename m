From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Mon, 17 Aug 2020 07:32:29 +0000
Message-ID: <95605.rc471293781@nixpkgs.nixlore.dev>
In-Reply-To: <95605.rc471169297@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev> <95605.rc471169297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#discussion_r471293781
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pooch/default.nix b/pkgs/development/python-modules/pooch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "1k2vinlhkzl7lzhvbz20x3a2r2zqqila0yxg3a3fax2r6qxbxxzi";
> +  };
> +
> +  propagatedBuildInputs = [ packaging appdirs requests ];
> +
> +  doCheck = true;
> +
> +  checkInputs = [ pytest ];

Oops, I forgot to update following this: https://github.com/fatiando/pooch/blob/master/CONTRIBUTING.md#testing-your-code
Sorry about that
