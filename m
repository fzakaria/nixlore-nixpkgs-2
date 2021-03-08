From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pythonPackages.cairosvg: 2.5.1 -> 2.5.2; pythonPackages.celery: add missing requirement; cleanups, format,
Date: Mon, 08 Mar 2021 08:11:46 +0000
Message-ID: <115361.rc589235607@nixpkgs.nixlore.dev>
In-Reply-To: <115361.rc589226269@nixpkgs.nixlore.dev>
References: <115361@nixpkgs.nixlore.dev> <115361.rc589226269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115361#discussion_r589235607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/csvkit/default.nix b/pkgs/tools/text/csvkit/default.nix
> @@ -23,17 +23,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  pythonImportsCheck = [ "csvkit" ];
> +
>    meta = with lib; {
>      description = "A suite of command-line tools for converting to and working with CSV";
>      maintainers = with maintainers; [ vrthra ];
>      license = licenses.mit;
>      homepage = "https://github.com/wireservice/csvkit";
> +    # FAIL: test_to_sql_create_statement_with_schema (tests.test_agatesql.TestSQL)

Oh, you are right. sorry.
