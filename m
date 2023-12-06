From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] houdini: improve packaging
Date: Wed, 06 Dec 2023 01:57:50 +0000
Message-ID: <256685.rc1416551872@nixpkgs.nixlore.dev>
In-Reply-To: <256685.patch.fb1261bce44e@nixpkgs.nixlore.dev>
References: <256685@nixpkgs.nixlore.dev> <256685.patch.fb1261bce44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256685#discussion_r1416551872
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime-build.nix b/pkgs/applications/misc/houdini/runtime-build.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, requireFile, bc, version, src, eulaDate ? "2021-10-13"}:

```suggestion
{ lib, stdenv, requireFile, bc, version, src, eulaDate }:
```
