From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Sun, 07 Mar 2021 02:45:01 +0000
Message-ID: <108942.rc588962128@nixpkgs.nixlore.dev>
In-Reply-To: <108942.rc587962346@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.rc587962346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r588962128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    eventlet
> +  ];
> +
> +  doCheck = false; # tcp: protocol not found

That shouldn't happen. If this is not working the package wont work.
