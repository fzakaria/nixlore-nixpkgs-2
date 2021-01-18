From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol-db: 20180908 -> 20201221
Date: Mon, 18 Jan 2021 19:42:52 +0000
Message-ID: <106944.rc559767018@nixpkgs.nixlore.dev>
In-Reply-To: <106944.patch.7fa45a214b3a@nixpkgs.nixlore.dev>
References: <106944@nixpkgs.nixlore.dev> <106944.patch.7fa45a214b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106944#discussion_r559767018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/ddccontrol-db/default.nix b/pkgs/data/misc/ddccontrol-db/default.nix
> @@ -7,12 +7,12 @@
>  }:
>  
>  stdenv.mkDerivation {
> -  name = "ddccontrol-db-20180908";
> +  name = "ddccontrol-db-20201030";

```suggestion
  pname = "ddccontrol-db";
  version = "20201030";
```
