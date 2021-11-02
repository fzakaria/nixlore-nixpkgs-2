From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 02 Nov 2021 20:47:40 +0000
Message-ID: <144253.rc741450744@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.938a9e00c5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r741450744
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/cppe/default.nix b/pkgs/development/libraries/science/chemistry/cppe/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  propagatedBuildInputs = lib.optional enablePython pythonWP;
> +
> +  #pythonSitePackages = "lib/${pythonWP.executable}/site-packages";
> +  #setupHooks = lib.optional enablePython ./pythonBindingsHook.sh;

These lines can be removed?
