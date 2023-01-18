From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: 0.25.0 -> 0.26.1
Date: Wed, 18 Jan 2023 18:19:28 +0000
Message-ID: <209934.rc1073910842@nixpkgs.nixlore.dev>
In-Reply-To: <209934.rc1065934491@nixpkgs.nixlore.dev>
References: <209934@nixpkgs.nixlore.dev> <209934.rc1065934491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209934#discussion_r1073910842
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -29,29 +40,28 @@ buildPythonPackage rec {
> [...]
> -    pandas
> -    pandas-stubs
> +    aiohttp
>      requests
>      tqdm
> +  ] ++ lib.optionals (pythonOlder "3.8") [
>      typing-extensions
>    ];

Done.
