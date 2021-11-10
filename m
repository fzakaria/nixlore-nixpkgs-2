From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pynut2: init at 2.1.2
Date: Wed, 10 Nov 2021 13:12:15 +0000
Message-ID: <145204.rc746572087@nixpkgs.nixlore.dev>
In-Reply-To: <145204.rc745943413@nixpkgs.nixlore.dev>
References: <145204@nixpkgs.nixlore.dev> <145204.rc745943413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145204#discussion_r746572087
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynut2/default.nix b/pkgs/development/python-modules/pynut2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  # tests are broken, they import 'nut2', not 'pynut2.nut2'
> +  #checkInputs = [

Thank you, but after a more in depth look I noticed it's a lost cause

The tests are for and old api of the lib. I tried playing with those a bit, but I am not a python programmer and it's well beyond a few substitutions
