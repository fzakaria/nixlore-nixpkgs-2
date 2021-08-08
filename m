From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Sun, 08 Aug 2021 03:04:10 +0000
Message-ID: <133075.rc684705933@nixpkgs.nixlore.dev>
In-Reply-To: <133075.r724859133@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.r724859133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r684705933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatten-dict/default.nix b/pkgs/development/python-modules/flatten-dict/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  buildInputs = [ six ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/iterative/shtab";
> +    description = "A flexible utility for flattening and unflattening dict-like objects in Python";
> +    maintainers = with maintainers; [ ];

Needs to be set.
