From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Sun, 06 Aug 2023 05:36:02 +0000
Message-ID: <245670.rc1285155134@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1285016714@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1285016714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285155134
X-GitHub-Login: natsukium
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

I'd like to add that we rarely see the pattern without `with` in the **well-maintained** packages that we usually review.
