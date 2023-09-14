From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Thu, 14 Sep 2023 16:59:47 +0000
Message-ID: <227869.rc1326276658@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.bec31afea791@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.bec31afea791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1326276658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook flask requests flask-migrate periodiq ];
> +
> +  pytestFlagsArray = [ "-x" "tests/func/" ];
> +
> +  disabledTests = [
> +    # Requires a running docker container with postgres

there are some hooks to start a postgres instance for the tests but it is also fine to keep them ignored
