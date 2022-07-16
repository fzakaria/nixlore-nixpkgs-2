From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-07-15
Date: Sat, 16 Jul 2022 21:24:15 +0000
Message-ID: <181620.rc922722662@nixpkgs.nixlore.dev>
In-Reply-To: <181620@nixpkgs.nixlore.dev>
References: <181620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181620#discussion_r922722662
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ddt/default.nix b/pkgs/development/python-modules/ddt/default.nix
> @@ -16,16 +16,21 @@ buildPythonPackage rec {
> [...]
> +    # pytest can't import one file even with PYTHONPATH set
> +    rm test/test_named_data.py
> +  '';
> +
>    meta = with lib; {
>      description = "Data-Driven/Decorated Tests, a library to multiply test cases";
>      homepage = "https://github.com/txels/ddt";
> +    maintainer = with maintainer; [ ];

maintainers
