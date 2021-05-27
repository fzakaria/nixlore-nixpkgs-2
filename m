From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: Fix python bindings
Date: Thu, 27 May 2021 03:25:31 +0000
Message-ID: <123342.rc640260920@nixpkgs.nixlore.dev>
In-Reply-To: <123342.patch.d08be77171b3@nixpkgs.nixlore.dev>
References: <123342@nixpkgs.nixlore.dev> <123342.patch.d08be77171b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123342#discussion_r640260920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -56,6 +55,9 @@ stdenv.mkDerivation rec {
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
