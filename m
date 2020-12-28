From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-balance-workspace: init at 1.8.3
Date: Mon, 28 Dec 2020 23:38:27 +0000
Message-ID: <107740.rc549518978@nixpkgs.nixlore.dev>
In-Reply-To: <107740.patch.ad75bac50a02@nixpkgs.nixlore.dev>
References: <107740@nixpkgs.nixlore.dev> <107740.patch.ad75bac50a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107740#discussion_r549518978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/balance-workspace.nix b/pkgs/applications/window-managers/i3/balance-workspace.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1gndzrwff8gfdqjjxv4zf2h2k0x7y97w1c3mrjpihz8xd0hbnk4d";
> +  };
> +
> +  propagatedBuildInputs = [ i3ipc ];
> +  doCheck = false; # no test

Can this package be imported? If so please add a ``pythonImportsCheck = [ "i3-balance-workspace" ];``.
