From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-interpreter: init at 0.1.2
Date: Mon, 11 Sep 2023 12:39:05 +0000
Message-ID: <254431.rc1321486937@nixpkgs.nixlore.dev>
In-Reply-To: <254431.rc1321439442@nixpkgs.nixlore.dev>
References: <254431@nixpkgs.nixlore.dev> <254431.rc1321439442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254431#discussion_r1321486937
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokentrim/default.nix b/pkgs/development/python-modules/tokentrim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    tiktoken
> +  ];
> +

indeed https://github.com/KillianLucas/tokentrim/blob/main/tests/test_tokentrim.py
