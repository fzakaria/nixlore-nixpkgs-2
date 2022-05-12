From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Thu, 12 May 2022 17:45:57 +0000
Message-ID: <110962.rc871656437@nixpkgs.nixlore.dev>
In-Reply-To: <110962.patch.a53cddfeee18@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.patch.a53cddfeee18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r871656437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
> @@ -0,0 +1,67 @@
> +{ stdenv, lib, fetchFromGitHub, installShellFiles }:
> +stdenv.mkDerivation rec {
> +  version = "6.10.1";
> +  pname = "nb";

```suggestion
{ stdenv, lib, fetchFromGitHub, installShellFiles }:

stdenv.mkDerivation rec {
  pname = "nb";
  version = "6.10.1";
```
