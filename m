From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 13:38:49 +0000
Message-ID: <191532.rc978683243@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc978678202@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc978678202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978683243
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  checkInputs = with python.pkgs; [
> +    pytestCheckHook
> +    pytest-django
> +    pytest-factoryboy
> +  ];
> +
> +  # Deactivate debug mode during tests
> +  DEBUG = 0;

I can export it during `preCheckPhase`.
