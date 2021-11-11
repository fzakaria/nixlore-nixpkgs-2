From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyssh: init at 20210601-unstable
Date: Thu, 11 Nov 2021 16:17:33 +0000
Message-ID: <144029.rc747636921@nixpkgs.nixlore.dev>
In-Reply-To: <144029.patch.005a4a1704f3@nixpkgs.nixlore.dev>
References: <144029@nixpkgs.nixlore.dev> <144029.patch.005a4a1704f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144029#discussion_r747636921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinyssh/default.nix b/pkgs/tools/networking/tinyssh/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tinyssh";
> +  version = "20210601";
> +  src = fetchFromGitHub {

```suggestion
  version = "20210601";

  src = fetchFromGitHub {
```
