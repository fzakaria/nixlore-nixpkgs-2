From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shairport-sync: 4.1.1 -> 4.2
Date: Tue, 04 Jul 2023 20:23:33 +0000
Message-ID: <233428.rc1252337959@nixpkgs.nixlore.dev>
In-Reply-To: <233428.patch.75b0d82df73a@nixpkgs.nixlore.dev>
References: <233428@nixpkgs.nixlore.dev> <233428.patch.75b0d82df73a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233428#discussion_r1252337959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
> @@ -39,14 +39,14 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  version = "4.1.1";
> +  version = "4.2";
>    pname = "shairport-sync";

```suggestion
  pname = "shairport-sync";
  version = "4.2";
```
