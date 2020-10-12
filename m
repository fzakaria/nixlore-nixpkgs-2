From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 18:19:42 +0000
Message-ID: <100066.rc503461710@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc503453822@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc503453822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r503461710
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -28,7 +32,15 @@
> [...]
> +assert stdenv.lib.assertMsg (!ngspiceSupport)
> +  "nspiceSupport is deprecated. Use withNgspice instead.";
> +assert stdenv.lib.assertMsg (!oceSupport)
> +  "oceSupport is deprecated. Use withOCE instead.";
> +assert stdenv.lib.assertMsg (!scriptingSupport)
> +  "scriptingSupport is deprecated. Use withScripting instead.";
> +assert stdenv.lib.assertMsg (!withOCCT)
> +  "withOCCT is deprecated. Use withOCC instead.";

I meant only to change the message.
