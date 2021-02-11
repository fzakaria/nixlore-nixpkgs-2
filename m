From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maturin: replace name by pname
Date: Thu, 11 Feb 2021 16:09:38 +0000
Message-ID: <112775.rc574627601@nixpkgs.nixlore.dev>
In-Reply-To: <112775.patch.bbb28ccf1a25@nixpkgs.nixlore.dev>
References: <112775@nixpkgs.nixlore.dev> <112775.patch.bbb28ccf1a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112775#discussion_r574627601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/maturin/default.nix b/pkgs/development/tools/rust/maturin/default.nix
> @@ -4,7 +4,7 @@
>  let
>    inherit (darwin.apple_sdk.frameworks) Security;

Normally Security belongs into inputs and is inherited from all packages.
