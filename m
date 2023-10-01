From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Sun, 01 Oct 2023 19:29:43 +0000
Message-ID: <249553.rc1342178333@nixpkgs.nixlore.dev>
In-Reply-To: <249553.rc1305921157@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.rc1305921157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1342178333
X-GitHub-Login: AndersonTorres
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

Tests that download things should be deactivated.
