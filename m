From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Thu, 22 Apr 2021 10:01:45 +0000
Message-ID: <119892.rc618261422@nixpkgs.nixlore.dev>
In-Reply-To: <119892.rc618257383@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.rc618257383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r618261422
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    pytest-cov
> +    pytest-vcr
> +  ];
> +
> +  checkPhase = ''
> +    pytest tests

Oh, I see. Maybe we also want to change the order [in the docs](https://nixos.org/manual/nixpkgs/stable/#using-pytest) to suggest `pytestCheckHook` first in that case?
