From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Thu, 21 Apr 2022 00:23:44 +0000
Message-ID: <165484.rc854668837@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc854373916@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc854373916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r854668837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-5a4zvyf2vfz8aI6vFMI2vxekYrcUi/YuPFvZnUOx+Zs=";
> +  };
> +
> +  nativeBuildInputs = [ versioneer cython ];
> +  propagatedBuildInputs = [ contexttimer ];
> +
> +  checkInputs = [ pytest numpy ];
> +  # Using approach bellow bcs the tests fail with the pythonCheckHook

Can you add ``ImportError: cannot import name 'crevolve' from partially initialized module 'pyrevolve' (most likely due to a circular import)`` to the comment?
