From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: 1.14.0 -> 1.15.2
Date: Tue, 02 Feb 2021 13:41:04 +0000
Message-ID: <111649.rc568608487@nixpkgs.nixlore.dev>
In-Reply-To: <111649.rc568603797@nixpkgs.nixlore.dev>
References: <111649@nixpkgs.nixlore.dev> <111649.rc568603797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111649#discussion_r568608487
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pep508.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pep508.nix
> @@ -132,7 +132,7 @@ let
>                mVal = ''[a-zA-Z0-9\'"_\. ]+'';
>                mOp = "in|[!=<>]+";
>                e = stripStr exprs.value;
> -              m = builtins.map stripStr (builtins.match "^(${mVal}) *(${mOp}) *(${mVal})$" e);
> +              m = builtins.map stripStr (builtins.match ''^(${mVal}) *(${mOp}) *(${mVal})$'' e);

It doesn't matter.
