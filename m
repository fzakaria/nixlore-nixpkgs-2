From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.typical: init at 2.7.9
Date: Mon, 08 Nov 2021 16:19:03 +0000
Message-ID: <141515.rc744883644@nixpkgs.nixlore.dev>
In-Reply-To: <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
References: <141515@nixpkgs.nixlore.dev> <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141515#discussion_r744883644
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

Can we use poetry-core?
