From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciiidoctor-web-pdf: init at 1.0.0-alpha.14
Date: Sun, 24 Oct 2021 15:59:22 +0000
Message-ID: <142727.rc735137904@nixpkgs.nixlore.dev>
In-Reply-To: <142727.patch.aa6d2df82f34@nixpkgs.nixlore.dev>
References: <142727@nixpkgs.nixlore.dev> <142727.patch.aa6d2df82f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142727#discussion_r735137904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoctor-web-pdf/default.nix b/pkgs/tools/typesetting/asciidoctor-web-pdf/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, fetchFromGitHub, makeWrapper, mkYarnPackage, chromium }:
> +mkYarnPackage rec {

```suggestion
{ lib, fetchFromGitHub, makeWrapper, mkYarnPackage, chromium }:

mkYarnPackage rec {
```
