From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openshift: init at 0.12.0
Date: Tue, 20 Apr 2021 15:30:23 +0000
Message-ID: <119960.rc616796501@nixpkgs.nixlore.dev>
In-Reply-To: <119960.patch.b02d4a38d961@nixpkgs.nixlore.dev>
References: <119960@nixpkgs.nixlore.dev> <119960.patch.b02d4a38d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119960#discussion_r616796501
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openshift/default.nix b/pkgs/development/python-modules/openshift/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    jinja2
> +    kubernetes
> +    python-string-utils
> +    ruamel-yaml
> +    six
> +  ];
> +
> +  doCheck = false;

Why? Do the tests not pass? (ref [§15.20.1.2.3](https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages)) Are they not shipped in the Pypi build?

Please leave a comment, at least, and consider using a pythonImportsCheck if disabling tests cannot be avoided.
