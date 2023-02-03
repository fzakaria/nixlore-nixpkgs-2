From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2023.2.0 -> 2023.2.1
Date: Fri, 03 Feb 2023 14:45:44 +0000
Message-ID: <214361.rc1095881393@nixpkgs.nixlore.dev>
In-Reply-To: <214361.patch.ce693947e160@nixpkgs.nixlore.dev>
References: <214361@nixpkgs.nixlore.dev> <214361.patch.ce693947e160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214361#discussion_r1095881393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosomecomfort/default.nix b/pkgs/development/python-modules/aiosomecomfort/default.nix
> @@ -3,40 +3,32 @@
>  , fetchFromGitHub
>  , aiohttp
>  , prettytable
> -, mock
> -, pytestCheckHook
> +, python

```suggestion
```
