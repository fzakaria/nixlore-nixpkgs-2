From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 18:36:29 +0000
Message-ID: <170756.rc862385050@nixpkgs.nixlore.dev>
In-Reply-To: <170756.patch.7b4363195be8@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.patch.7b4363195be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862385050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython-sql/default.nix b/pkgs/development/python-modules/ipython-sql/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "0.4.0";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "catherinedevlin";
> +    repo = "ipython-sql";
> +    rev = "117764caf099d80100ed4b09fc004b55eed6f121";

https://github.com/catherinedevlin/ipython-sql/issues/211
