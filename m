From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tinycss2: 1.1.0 -> 1.1.1
Date: Sun, 28 Aug 2022 12:30:24 +0000
Message-ID: <187581.rc956721071@nixpkgs.nixlore.dev>
In-Reply-To: <187581.patch.28fa56d1fce8@nixpkgs.nixlore.dev>
References: <187581@nixpkgs.nixlore.dev> <187581.patch.28fa56d1fce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187581#discussion_r956721071
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
> @@ -4,38 +4,41 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +
>    meta = with lib; {
>      description = "Low-level CSS parser for Python";
>      homepage = "https://github.com/Kozea/tinycss2";
>      license = licenses.bsd3;
> +    maintainers = with maintaners; [ onny ];

typo breaks eval
