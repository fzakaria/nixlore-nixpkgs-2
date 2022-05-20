From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Fri, 20 May 2022 10:04:45 +0000
Message-ID: <173141.rc877973041@nixpkgs.nixlore.dev>
In-Reply-To: <173141.rc877309439@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.rc877309439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r877973041
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal-solver/default.nix b/pkgs/development/python-modules/deal-solver/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  version = "0.1.0";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "life4";
> +    repo = pname;
> +    rev = "refs/tags/${version}";

This is intentional and comming from [here](https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8)
