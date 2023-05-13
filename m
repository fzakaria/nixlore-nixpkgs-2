From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustache-tcl: init at 1.1.3.4
Date: Sat, 13 May 2023 22:09:28 +0000
Message-ID: <231351.rc1193045554@nixpkgs.nixlore.dev>
In-Reply-To: <231351.patch.c7f171bb1466@nixpkgs.nixlore.dev>
References: <231351@nixpkgs.nixlore.dev> <231351.patch.c7f171bb1466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231351#discussion_r1193045554
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mustache-tcl/default.nix b/pkgs/development/libraries/mustache-tcl/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchzip, tcl, tcllib }:
> +
> +tcl.mkTclDerivation {
> +  pname = "mustache-tcl";
> +  version = "1.1.3.4";
> +
> +  src = fetchzip {
> +    url = "https://github.com/ianka/mustache.tcl/archive/refs/tags/v1.1.3.4.zip";

```suggestion
    url = "https://github.com/ianka/mustache.tcl/archive/refs/tags/v${version}.zip";
```
