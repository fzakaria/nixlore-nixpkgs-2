From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Thu, 05 Oct 2023 16:46:49 +0000
Message-ID: <249553.rc1347715089@nixpkgs.nixlore.dev>
In-Reply-To: <249553.rc1305921157@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.rc1305921157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1347715089
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    python = "py3";
> +  };
> +
> +  nativeBuildInputs = [
> +    requests
> +    tqdm
> +  ];
> +

> > All 14 tests do :(
> 
> Is it possible to predownload them?

If not, a comment nead `doCheck` would be nice.
