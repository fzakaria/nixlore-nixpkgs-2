From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Mon, 03 Apr 2023 12:13:27 +0000
Message-ID: <211829.rc1155878475@nixpkgs.nixlore.dev>
In-Reply-To: <211829.rc1132898851@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.rc1132898851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1155878475
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymeta3/default.nix b/pkgs/development/python-modules/pymeta3/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "pymeta" ];
> +
> +  checkInputs = [ twisted ];
> +
> +  # Tests broken on Python 3 (upstream bugs)
> +  doCheck = false;

I know, I just wanted to indicate the reason I'm not running the tests. Do you suggest that I remove that line?
