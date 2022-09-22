From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-security-too: fix build failure
Date: Thu, 22 Sep 2022 22:05:27 +0000
Message-ID: <192456.rc978127234@nixpkgs.nixlore.dev>
In-Reply-To: <192456.patch.283707a3ef94@nixpkgs.nixlore.dev>
References: <192456@nixpkgs.nixlore.dev> <192456.patch.283707a3ef94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192456#discussion_r978127234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mailman/default.nix b/pkgs/development/python-modules/flask-mailman/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    flask
> +    mkdocs-material-extensions
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +
> +  ];

```suggestion
  ];
```
