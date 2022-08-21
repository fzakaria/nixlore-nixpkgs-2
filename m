From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lizard: init at 1.17.10
Date: Sun, 21 Aug 2022 03:18:46 +0000
Message-ID: <187155.rc950780198@nixpkgs.nixlore.dev>
In-Reply-To: <187155.patch.9172d3b2de23@nixpkgs.nixlore.dev>
References: <187155@nixpkgs.nixlore.dev> <187155.patch.9172d3b2de23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187155#discussion_r950780198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    mock
> +  ];
> +
> +  propagatedBuildInputs = [ jinja2 ];

```suggestion
  propagatedBuildInputs = [ jinja2 ];

  checkInputs = [
    pytestCheckHook
    mock
  ];
```
