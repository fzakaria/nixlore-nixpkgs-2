From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 09:25:17 +0000
Message-ID: <124181.rc637810967@nixpkgs.nixlore.dev>
In-Reply-To: <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r637810967
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sdrplay.nix b/nixos/modules/services/misc/sdrplay.nix
> @@ -0,0 +1,15 @@
> +{ config, lib, pkgs, sdrplay, ... }:
> +with lib;
> +{
> +  options.services.sdrplay_api = {

```suggestion
  options.services.sdrplayApi = {
```
