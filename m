From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 17:39:17 +0000
Message-ID: <100066.rc503441328@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502941128@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502941128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r503441328
X-GitHub-Login: matthuszagh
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

I removed all defaults in addition to the `with<feature>` ones since they're all provided in default.nix. Let me know if that's too far and I'll add those back in.
