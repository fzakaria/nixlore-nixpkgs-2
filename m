From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Fri, 02 Jun 2023 09:27:28 +0000
Message-ID: <235454.rc1214142221@nixpkgs.nixlore.dev>
In-Reply-To: <235454.r1456913477@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.r1456913477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1214142221
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/vera/default.nix b/pkgs/development/tools/analysis/vera/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, tcl
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "vera";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {

Consider using the [upstream bitbucket](https://bitbucket.org/verateam/vera/wiki/Home). The Github is just a replication

```suggestion
  src = fetchFromBitbucket {
```
