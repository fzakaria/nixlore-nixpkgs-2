From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] disfetch: init at 1.12
Date: Mon, 28 Dec 2020 15:15:13 +0000
Message-ID: <107788.rc549382895@nixpkgs.nixlore.dev>
In-Reply-To: <107788.r559185281@nixpkgs.nixlore.dev>
References: <107788@nixpkgs.nixlore.dev> <107788.r559185281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107788#discussion_r549382895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/disfetch/default.nix b/pkgs/tools/misc/disfetch/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub }: stdenv.mkDerivation rec {

```suggestion
, fetchFromGitHub }:

stdenv.mkDerivation rec {
```
