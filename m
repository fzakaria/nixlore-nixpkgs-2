From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Mon, 10 May 2021 23:27:26 +0000
Message-ID: <122324.rc629745453@nixpkgs.nixlore.dev>
In-Reply-To: <122324.patch.6956cc7ab339@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev> <122324.patch.6956cc7ab339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#discussion_r629745453
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chiabip158/default.nix b/pkgs/development/python-modules/chiabip158/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ pybind11 ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabled = pythonOlder "3.7";
> +

please move to under version attr location.
