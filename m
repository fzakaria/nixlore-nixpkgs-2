From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typing-extensions: 4.5.0 -> 4.7.1
Date: Mon, 17 Jul 2023 01:20:48 +0000
Message-ID: <243861.rc1264780271@nixpkgs.nixlore.dev>
In-Reply-To: <243861.patch.f87ce0b9fdcc@nixpkgs.nixlore.dev>
References: <243861@nixpkgs.nixlore.dev> <243861.patch.f87ce0b9fdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243861#discussion_r1264780271
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
> @@ -32,7 +32,8 @@ buildPythonPackage rec {
>    ];
>  
>    meta = with lib; {
> -    description = "Backported and Experimental Type Hints for Python 3.5+";
> +    description = "Backported and Experimental Type Hints for Python";
> +    changelog = "https://github.com/python/typing_extensions/blob/main/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/python/typing_extensions/blob/${src.rev}/CHANGELOG.md";
```
