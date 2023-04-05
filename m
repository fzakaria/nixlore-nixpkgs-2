From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jiwer: init at 3.0.1
Date: Wed, 05 Apr 2023 23:42:29 +0000
Message-ID: <224464.rc1159133464@nixpkgs.nixlore.dev>
In-Reply-To: <224464.patch.8fd99e121283@nixpkgs.nixlore.dev>
References: <224464@nixpkgs.nixlore.dev> <224464.patch.8fd99e121283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224464#discussion_r1159133464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jiwer/default.nix b/pkgs/development/python-modules/jiwer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rapidfuzz
> +    click
> +  ];
> +
> +  pythonImportsCheck = [ "jiwer" ];
> +
> +  meta = with lib; {
> +    description = "JiWER is a simple and fast python package to evaluate an automatic speech recognition system";

> `meta.description` should not start with the package name.

(https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes)
