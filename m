From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zola: unstable-2021-07-10 -> unstable-2021-07-14
Date: Wed, 21 Jul 2021 11:09:46 +0000
Message-ID: <130569.rc673878923@nixpkgs.nixlore.dev>
In-Reply-To: <130569.patch.c051d5fcbfd6@nixpkgs.nixlore.dev>
References: <130569@nixpkgs.nixlore.dev> <130569.patch.c051d5fcbfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130569#discussion_r673878923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
> @@ -2,17 +2,17 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "zola";
> -  version = "unstable-2021-07-10";
> +  version = "unstable-2021-07-14";

```suggestion
  version = "0.14.0";
```
