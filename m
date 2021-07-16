From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymunk: init at 6.0.0
Date: Fri, 16 Jul 2021 06:52:44 +0000
Message-ID: <130329.rc671009458@nixpkgs.nixlore.dev>
In-Reply-To: <130329.patch.443a880ccba0@nixpkgs.nixlore.dev>
References: <130329@nixpkgs.nixlore.dev> <130329.patch.443a880ccba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130329#discussion_r671009458
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest pymunk/tests/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pymunk is a easy-to-use pythonic 2d physics library that can be used whenever you need 2d rigid body physics from Python";

the description should really be able to fit on a line
```suggestion
    description = "2d physics library";
```
