From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.aiofiles: enable tests
Date: Thu, 26 Aug 2021 12:22:22 +0000
Message-ID: <135518.rc696576008@nixpkgs.nixlore.dev>
In-Reply-To: <135518.patch.43dfcd24e2ff@nixpkgs.nixlore.dev>
References: <135518@nixpkgs.nixlore.dev> <135518.patch.43dfcd24e2ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135518#discussion_r696576008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiofiles/default.nix b/pkgs/development/python-modules/aiofiles/default.nix
> @@ -1,22 +1,40 @@
>  { lib

```suggestion
{ stdenv
, lib
```
