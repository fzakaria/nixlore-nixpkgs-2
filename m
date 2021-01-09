From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zha-quirks: remove conftest as a checkInput
Date: Sat, 09 Jan 2021 16:27:56 +0000
Message-ID: <108846.rc554444932@nixpkgs.nixlore.dev>
In-Reply-To: <108846.patch.7389fd597a62@nixpkgs.nixlore.dev>
References: <108846@nixpkgs.nixlore.dev> <108846.patch.7389fd597a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108846#discussion_r554444932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
> @@ -3,7 +3,6 @@
>  , fetchFromGitHub
>  , aiohttp
>  , zigpy
> -, conftest
>  , asynctest

```suggestion
, pytest-asyncio
```
