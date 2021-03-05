From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Fri, 05 Mar 2021 01:41:26 +0000
Message-ID: <108942.rc587962346@nixpkgs.nixlore.dev>
In-Reply-To: <108942.patch.c6b1d8ad0381@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.patch.c6b1d8ad0381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r587962346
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

```suggestion
  doCheck = false; # tcp: protocol not found
  pythonImportsCheck = [ "deezer" ];
```
