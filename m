From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 13 Sep 2021 13:55:58 +0000
Message-ID: <136924.rc707359467@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661556@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r707359467
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ twisted pyopenssl service-identity ];
> +
> +  buildInputs = [ ];
> +

Done.
