From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-later: init at 2.0.6
Date: Wed, 23 Mar 2022 02:11:06 +0000
Message-ID: <165287.rc832776430@nixpkgs.nixlore.dev>
In-Reply-To: <165287.patch.272b9436babf@nixpkgs.nixlore.dev>
References: <165287@nixpkgs.nixlore.dev> <165287.patch.272b9436babf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165287#discussion_r832776430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-later/default.nix b/pkgs/development/python-modules/ansible-later/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    python-json-logger
> +    pyyaml
> +    toolz
> +    unidiff
> +    yamllint
> +  ];
> +
> +  doCheck = false;

```suggestion
  # no tests
  doCheck = false;
```
