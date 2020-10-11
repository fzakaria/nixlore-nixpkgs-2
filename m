From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 11 Oct 2020 17:16:23 +0000
Message-ID: <100066.rc502941971@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502941128@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502941128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502941971
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -25,13 +25,13 @@
>  , stable ? true
>  , baseName ? "kicad"
>  , versions ? { }
> -, oceSupport ? false
> +, withOCE ? false

It would be preferred to put out the defaults in `default.nix` and not list them here as well, as again - `default.nix` is the 1st thing a 3rd party reader reads.
