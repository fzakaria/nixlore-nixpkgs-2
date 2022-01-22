From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytarchive: 0.3.0 -> 2021-12-29
Date: Sat, 22 Jan 2022 19:14:15 +0000
Message-ID: <156181.rc790175739@nixpkgs.nixlore.dev>
In-Reply-To: <156181.patch.d00bd8a42962@nixpkgs.nixlore.dev>
References: <156181@nixpkgs.nixlore.dev> <156181.patch.d00bd8a42962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156181#discussion_r790175739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytarchive/default.nix b/pkgs/tools/misc/ytarchive/default.nix
> @@ -1,14 +1,14 @@
>  { lib, buildGoModule, fetchFromGitHub }:
>  
>  buildGoModule rec {
> -  pname = "ytarchive";
> -  version = "0.3.0";
> +  pname = "ytarchive-unstable";
> +  version = "2021-12-29";

```suggestion
  pname = "ytarchive";
  version = "unstable-2021-12-29";
```
