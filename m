From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Wed, 01 Dec 2021 14:41:33 +0000
Message-ID: <146994.rc760248998@nixpkgs.nixlore.dev>
In-Reply-To: <146994.rc754286202@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.rc754286202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r760248998
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    ruyaml
> +  ];
> +
> +  checkInputs = [
> +    pytest

Running: `nix-env -f $(git rev-parse --show-toplevel) -iA yamlfix -vvv`
Fails with `pytestCheckHook` but succeeds with `pytest`. The binary works for me on `Linux 5.13.19_1 x86_64 GNU/Linux`.
Does pytestCheckHook cover more architectures or does it bring more stability?
