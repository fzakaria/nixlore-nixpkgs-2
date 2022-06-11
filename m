From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memray: init at 1.1.0
Date: Sat, 11 Jun 2022 00:22:01 +0000
Message-ID: <177234.rc894951114@nixpkgs.nixlore.dev>
In-Reply-To: <177234.patch.5fb19e9cc368@nixpkgs.nixlore.dev>
References: <177234@nixpkgs.nixlore.dev> <177234.patch.5fb19e9cc368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177234#discussion_r894951114
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/memray/default.nix b/pkgs/development/tools/memray/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bloomberg";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-EiAwxV6jtb/oG+aaWLnF96h1ElyTI8HXt/4wIN3Y10M=";
> +  };
> +
> +  doCheck = false;

Can you add a comment explaining why the tests need to be disabled?
