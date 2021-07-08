From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfis: init at 0.6.5
Date: Thu, 08 Jul 2021 11:48:57 +0000
Message-ID: <129563.rc666119881@nixpkgs.nixlore.dev>
In-Reply-To: <129563.patch.1a995d263f32@nixpkgs.nixlore.dev>
References: <129563@nixpkgs.nixlore.dev> <129563.patch.1a995d263f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129563#discussion_r666119881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config
> +, withGui ? false, webkitgtk, Cocoa ? null, WebKit ? null

```suggestion
, withGui ? false, webkitgtk, Cocoa, WebKit
```
Those can never be null.
