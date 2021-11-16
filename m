From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.73.0
Date: Tue, 16 Nov 2021 15:16:18 +0000
Message-ID: <141763.rc750377294@nixpkgs.nixlore.dev>
In-Reply-To: <141763.patch.7786defb2f1b@nixpkgs.nixlore.dev>
References: <141763@nixpkgs.nixlore.dev> <141763.patch.7786defb2f1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141763#discussion_r750377294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/semgrep/default.nix b/pkgs/development/tools/semgrep/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchzip, stdenv }:
> +stdenv.mkDerivation rec {

```suggestion
{ lib, fetchzip, stdenv }:

stdenv.mkDerivation rec {
```
