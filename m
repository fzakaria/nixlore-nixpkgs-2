From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Fri, 05 Mar 2021 01:40:52 +0000
Message-ID: <108942.rc587962188@nixpkgs.nixlore.dev>
In-Reply-To: <108942.patch.dc06b573bddc@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.patch.dc06b573bddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r587962188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deemix/default.nix b/pkgs/development/python-modules/deemix/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pycryptodomex
> +    mutagen
> +    requests
> +    spotipy
> +    deezer-py
> +  ];
> +
> +  doCheck = false; # tcp: protocol not found

```suggestion
  doCheck = false; # tcp: protocol not found
  pythonImportsCheck = [ "deemix" ];
```
