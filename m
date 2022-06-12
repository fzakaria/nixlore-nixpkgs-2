From: "MatthiasBenaets" <MatthiasBenaets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 12 Jun 2022 18:36:41 +0000
Message-ID: <176819.rc895217944@nixpkgs.nixlore.dev>
In-Reply-To: <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r895217944
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,23 @@
> +{ cmake, fetchFromGitHub, lib, pkgconfig, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fastfetch";
> +  version = "1.5.2";

```suggestion
  version = "1.5.3";
```
Might as well change to the newest version since it came out on the same date.
