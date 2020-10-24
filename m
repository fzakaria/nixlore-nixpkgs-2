From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pygtrie, betacode}: init
Date: Sat, 24 Oct 2020 19:01:08 +0000
Message-ID: <101255.rc511503363@nixpkgs.nixlore.dev>
In-Reply-To: <101255.patch.cd63b94b0d96@nixpkgs.nixlore.dev>
References: <101255@nixpkgs.nixlore.dev> <101255.patch.cd63b94b0d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101255#discussion_r511503363
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betacode/default.nix b/pkgs/development/python-modules/betacode/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0s84kd9vblbjz61q7zchx64a6hmdqb4lillna5ryh0g9ij76g6r5";
> +  };
> +  preBuild = ''echo > README.rst'';
> +  disabled = !isPy3k;
> +  propagatedBuildInputs = [ pygtrie ];
> +  doCheck = false;

a comment why its disabled (in the code) is helpful.
