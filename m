From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Thu, 18 May 2023 21:21:33 +0000
Message-ID: <231548.rc1198319050@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.6b6d9477169f@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.6b6d9477169f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1198319050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringparser/default.nix b/pkgs/development/python-modules/stringparser/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hgrecco";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-uyeHuH0UfpZqh7sMRI6+fR/Rr2jSzdR+5O/MtzslO5w=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools setuptools-scm wheel ];

wheel should not be necessary here normally
