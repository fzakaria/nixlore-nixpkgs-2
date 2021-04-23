From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Fri, 23 Apr 2021 06:58:53 +0000
Message-ID: <120009.rc618984001@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc618964237@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc618964237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618984001
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urlpy/default.nix b/pkgs/development/python-modules/urlpy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = lib.optionals (pythonAtLeast "3.9") [
> +    "test_unknown_protocol"
> +  ];

The repo is a fork and has issues disabled, so I can't file an issue. I just added a comment with the error
