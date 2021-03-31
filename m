From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.freebox-api: init at 0.0.9
Date: Wed, 31 Mar 2021 23:50:48 +0000
Message-ID: <113708.rc605291148@nixpkgs.nixlore.dev>
In-Reply-To: <113708.patch.b5ca64d3811b@nixpkgs.nixlore.dev>
References: <113708@nixpkgs.nixlore.dev> <113708.patch.b5ca64d3811b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113708#discussion_r605291148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freebox-api/default.nix b/pkgs/development/python-modules/freebox-api/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hacf-fr";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0qn7jqfbp850aqgfsxjfv14myi6idz6sf7024p6wpqpa2xk0vfiq";
> +  };
> +
> +  nativeBuildInputs = [ poetry ];

poetry-core?
