From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Sun, 06 Aug 2023 06:37:33 +0000
Message-ID: <245670.rc1285160343@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1285016714@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1285016714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285160343
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    pyupgrade = [ python3.pkgs.pyupgrade ];
> +    ruff = [ ruff ];
> +  };
> +
> +  propagatedBuildInputs =
> +    [
> +      # Based on https://github.com/nbQA-dev/nbQA/blob/1.7.0/setup.cfg#L31-L35
> +      python3.pkgs.autopep8

Cool, I'll use `with` since you both recommend it. Thank you!
