From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudscraper: init at 1.2.52
Date: Mon, 28 Dec 2020 15:02:41 +0000
Message-ID: <107796.rc549378403@nixpkgs.nixlore.dev>
In-Reply-To: <107796.patch.33ec84a39b32@nixpkgs.nixlore.dev>
References: <107796@nixpkgs.nixlore.dev> <107796.patch.33ec84a39b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107796#discussion_r549378403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudscraper/default.nix b/pkgs/development/python-modules/cloudscraper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    requests
> +    requests-toolbelt
> +    pyparsing
> +  ];
> +
> +  # The tests require several other dependencies, some of which aren't in
> +  # nixpkgs yet, and also aren't included in the PyPI bundle.  TODO.
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "cloudscraper" ];
```
