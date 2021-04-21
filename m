From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:13:35 +0000
Message-ID: <120009.rc617114689@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.6079757a7a6e@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.6079757a7a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617114689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gemfileparser/default.nix b/pkgs/development/python-modules/gemfileparser/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "gemfileparser";
> +  version = "0.8.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "839592e49ea3fd985cec003ef58f8e77009a69ed7644a0c0acc94cf6dd9b8d6e";
> +  };
> +

Missing checkPhase and pythonImportsCheck.
