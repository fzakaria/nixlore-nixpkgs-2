From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Thu, 22 Apr 2021 22:09:13 +0000
Message-ID: <120009.rc618769432@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617729298@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617729298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618769432
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    typecode-libmagic
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkPhase = ''

should be able to do as part of `preCheck`. As I believe pythonImportsCheck is part of the `preDist` phase
