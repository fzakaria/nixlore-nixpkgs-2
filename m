From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:33:57 +0000
Message-ID: <120009.rc617359840@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.5b7ba25dc918@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.5b7ba25dc918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617359840
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urlpy/default.nix b/pkgs/development/python-modules/urlpy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "e98ead47f4e422ca35080fd60a039f4546b7788bbba1b0a542a34c193dfba4bc";
> +  };
> +
> +  propagatedBuildInputs = [
> +    publicsuffix2
> +  ];
> +
> +  # pypi source doesn't include the test file

Can you use `fetchFromGitHub`?
