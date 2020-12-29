From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.jupyterlab: 2.2.9 -> 3.0.11
Date: Tue, 29 Dec 2020 14:37:03 +0000
Message-ID: <107869.rc549727449@nixpkgs.nixlore.dev>
In-Reply-To: <107869.patch.d9728515e637@nixpkgs.nixlore.dev>
References: <107869@nixpkgs.nixlore.dev> <107869.patch.d9728515e637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107869#discussion_r549727449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  # this is a new package and not all tests pass
> +  doCheck = false;
> +
> +  checkPhase = ''
> +    pytest tests/
> +  '';
> +

This can be removed with pytestCheckHook I think.
