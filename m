From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-youtube: init at 0.9.0
Date: Tue, 18 Jul 2023 02:54:30 +0000
Message-ID: <242567.rc1266129698@nixpkgs.nixlore.dev>
In-Reply-To: <242567.rc1264754706@nixpkgs.nixlore.dev>
References: <242567@nixpkgs.nixlore.dev> <242567.rc1264754706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242567#discussion_r1266129698
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyyoutube" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    responses
> +    pytest
> +    pytest-cov

Thx! Done in [force-push](https://github.com/NixOS/nixpkgs/compare/c7ad518b6de3b2652caf335e94e8b8d8188c1931..1ea6bd071f9f4e108f5b8f3504d18bf7ece79e76).
