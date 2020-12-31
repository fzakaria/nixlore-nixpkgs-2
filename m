From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbe: init at 1.0.0
Date: Thu, 31 Dec 2020 12:46:12 +0000
Message-ID: <107892.rc550476261@nixpkgs.nixlore.dev>
In-Reply-To: <107892.patch.7b34fb70f730@nixpkgs.nixlore.dev>
References: <107892@nixpkgs.nixlore.dev> <107892.patch.7b34fb70f730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107892#discussion_r550476261
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/herbe/default.nix b/pkgs/applications/misc/herbe/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchFromGitHub, libX11, libXft, freetype }:

```suggestion
{ stdenv, lib, fetchFromGitHub, libX11, libXft, freetype, patches ? [ ] }:
```
