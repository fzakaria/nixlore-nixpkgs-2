From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Tue, 05 Oct 2021 20:37:22 +0000
Message-ID: <139316.rc722666197@nixpkgs.nixlore.dev>
In-Reply-To: <139316.r771959469@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev> <139316.r771959469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#discussion_r722666197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/z3c_testsetup/default.nix b/pkgs/development/python-modules/z3c_testsetup/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = [
> +    setuptools
> +    zope_testing
> +    martian
> +    six
> +  ];
> +
> +  doCheck = false; # Missing too many dependencies: zope.app.testing +25; zope.app.zcmlfiles +40.

over 40 packages!?
