From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.typical: init at 2.7.9
Date: Sat, 13 Nov 2021 19:09:52 +0000
Message-ID: <141515.rc748754945@nixpkgs.nixlore.dev>
In-Reply-To: <141515.rc744883644@nixpkgs.nixlore.dev>
References: <141515@nixpkgs.nixlore.dev> <141515.rc744883644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141515#discussion_r748754945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typical/default.nix b/pkgs/development/python-modules/typical/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "seandstewart";
> +    repo = "typical";
> +    rev = "v${version}";
> +    sha256 = "sha256-ilD8yP1iMPAESsHfQCaY33HjBtrzQ2Px1ylBFcpfIuU=";
> +  };
> +
> +  nativeBuildInputs = [ poetry ];

If you know how to change the code to poetry-core we could make a patch, if not that is also okay.
