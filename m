From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickup: init at 3.1.2
Date: Tue, 14 Mar 2023 00:32:40 +0000
Message-ID: <208733.rc1134749158@nixpkgs.nixlore.dev>
In-Reply-To: <208733.patch.6675fcd5ec8f@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev> <208733.patch.6675fcd5ec8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733#discussion_r1134749158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/clickup/default.nix b/pkgs/applications/office/clickup/default.nix
> @@ -0,0 +1,68 @@
> +{ lib, stdenv, fetchurl, appimageTools, makeWrapper, undmg, unzip }:
> +
> +let
> +  pname = "clickup";
> +  name = "ClickUp";

```suggestion
```
The variable name is rather confusing because pname+version is name but I don't think we need it at all. Just hardcode the string.
