From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pglast: 4.1 -> 5.0
Date: Tue, 21 Feb 2023 08:44:45 +0000
Message-ID: <217432.rc1112737701@nixpkgs.nixlore.dev>
In-Reply-To: <217432.patch.cb3a27940cf1@nixpkgs.nixlore.dev>
References: <217432@nixpkgs.nixlore.dev> <217432.patch.cb3a27940cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217432#discussion_r1112737701
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pglast/default.nix b/pkgs/development/python-modules/pglast/default.nix
> @@ -43,5 +43,6 @@ buildPythonPackage rec {
>      changelog = "https://github.com/lelit/pglast/raw/v${version}/CHANGES.rst";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ marsam ];
> +    mainProgram = "pgpp";

Would it make sense to have `pgpp` with `toPythonApplication` in `all-packages.nix`?
