From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saleae-logic-2: init at 2.3.33
Date: Mon, 16 Aug 2021 13:25:56 +0000
Message-ID: <134284.rc689535635@nixpkgs.nixlore.dev>
In-Reply-To: <134284.patch.3a9a6863a7d4@nixpkgs.nixlore.dev>
References: <134284@nixpkgs.nixlore.dev> <134284.patch.3a9a6863a7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134284#discussion_r689535635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic-2/default.nix b/pkgs/development/tools/misc/saleae-logic-2/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchurl, appimageTools }:
> +let name = "saleae-logic-2";

```suggestion
let
  name = "saleae-logic-2";
```
Please format the file with nixpkgs-fmt.
