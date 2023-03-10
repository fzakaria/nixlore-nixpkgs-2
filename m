From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Fri, 10 Mar 2023 21:18:28 +0000
Message-ID: <211829.rc1132898851@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.3f60b063420b@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.3f60b063420b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1132898851
X-GitHub-Login: SuperSandro2000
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

FYI python2 is unuspported
