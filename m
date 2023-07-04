From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Tue, 04 Jul 2023 13:35:14 +0000
Message-ID: <241386.rc1252040448@nixpkgs.nixlore.dev>
In-Reply-To: <241386.r1512906155@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev> <241386.r1512906155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#discussion_r1252040448
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xontrib-abbrevs/default.nix b/pkgs/development/python-modules/xontrib-abbrevs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  checkInputs = [
> +    pytest
> +    xonsh
> +  ];
> +
> +  meta = with lib; {
> +    description = "Command abbreviations. This expands input words as you type.";
> +    homepage = "https://github.com/xonsh/${name}";

Developers tend to open this link from within their editor, so a substitution here is not a good idea.
