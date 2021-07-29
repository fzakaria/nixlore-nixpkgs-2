From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 29 Jul 2021 12:04:24 +0000
Message-ID: <131891.rc679088134@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r679088134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
> @@ -0,0 +1,53 @@
> +# given a pakcage with an executable and an icon, make a darwin application for
> +# it.
> +
> +{stdenv, lib, makeicns, runCommandLocal}:
> +{ name # The name of the Application file

```suggestion
# given a package with an executable and an icon, make a darwin application for it.

{ stdenv, lib, makeicns, runCommandLocal }:

{ name # The name of the Application file
```
