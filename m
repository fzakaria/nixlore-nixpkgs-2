From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-server-proxy: init at 1.5.4
Date: Wed, 27 Jan 2021 08:59:46 +0000
Message-ID: <110907.rc565132930@nixpkgs.nixlore.dev>
In-Reply-To: <110907.patch.f27edf057845@nixpkgs.nixlore.dev>
References: <110907@nixpkgs.nixlore.dev> <110907.patch.f27edf057845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110907#discussion_r565132930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-proxy/default.nix b/pkgs/development/python-modules/jupyter-server-proxy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    notebook
> +    simpervisor
> +    aiohttp
> +  ];
> +
> +  checkInputs = [

We do not require checkInputs if no tests are run.
