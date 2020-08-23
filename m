From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdragon: Init at 1.1.1
Date: Sun, 23 Aug 2020 17:42:36 +0000
Message-ID: <95925.rc475245870@nixpkgs.nixlore.dev>
In-Reply-To: <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
References: <95925@nixpkgs.nixlore.dev> <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95925#discussion_r475245870
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xdragon/default.nix b/pkgs/applications/misc/xdragon/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, gtk3 }:

pkgconfig is an alias
```suggestion
{ stdenv, fetchFromGitHub, pkg-config, gtk3 }:
```
