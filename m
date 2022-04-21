From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wifi: init 0.3.5
Date: Thu, 21 Apr 2022 13:52:55 +0000
Message-ID: <168917.rc855210789@nixpkgs.nixlore.dev>
In-Reply-To: <168917.rc851680670@nixpkgs.nixlore.dev>
References: <168917@nixpkgs.nixlore.dev> <168917.rc851680670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168917#discussion_r855210789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wifi/default.nix b/pkgs/development/python-modules/wifi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      inherit wirelesstools;
> +    })
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pbkdf2
> +  ];
> +

I didn't mean that but I think you couldn't know it. The tests are run trough `python setup.py test` which is depreacted by upstream. Ideally we want to run the tests with pytestCheckHook if possible.
