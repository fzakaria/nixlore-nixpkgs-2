From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Thu, 06 Jul 2023 06:31:34 +0000
Message-ID: <241458.rc1253994406@nixpkgs.nixlore.dev>
In-Reply-To: <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev> <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#discussion_r1253994406
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -84,12 +85,12 @@ buildPythonPackage rec {
> [...]
> +    tomli
> +    tomli-w
>      urllib3
>      virtualenv
>    ] ++ lib.optionals (stdenv.isDarwin) [
>      xattr
> -  ] ++ lib.optionals (pythonOlder "3.11") [
> -    tomli

Please revert to using this optional dependency for `tomli`.
