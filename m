From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.prefect: init at 2.14.13
Date: Fri, 20 Oct 2023 02:31:38 +0000
Message-ID: <260496.rc1366373530@nixpkgs.nixlore.dev>
In-Reply-To: <260496.rc1365966339@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev> <260496.rc1365966339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496#discussion_r1366373530
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asgi-lifespan/default.nix b/pkgs/development/python-modules/asgi-lifespan/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    #rm testing/test_argcomplete.py
> +  '';
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  propagatedBuildInputs = [

Thanks for the catch!
