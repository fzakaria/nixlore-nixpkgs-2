From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hackgen-font: init at 2.7.1
Date: Sat, 22 Oct 2022 03:58:23 +0000
Message-ID: <196848.rc1002323769@nixpkgs.nixlore.dev>
In-Reply-To: <196848.patch.d7ce65a977a0@nixpkgs.nixlore.dev>
References: <196848@nixpkgs.nixlore.dev> <196848.patch.d7ce65a977a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196848#discussion_r1002323769
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/hackgen/default.nix b/pkgs/data/fonts/hackgen/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  fetchzip,
> +}: let
> +  version = "2.7.1";
> +in
> +  fetchzip {

Remove this indentation.

```suggestion
fetchzip rec{
```
