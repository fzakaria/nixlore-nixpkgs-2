From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.6.3 -> 3.8.1
Date: Tue, 27 Apr 2021 12:49:32 +0000
Message-ID: <120723.rc621175852@nixpkgs.nixlore.dev>
In-Reply-To: <120723.patch.5bf7ee0a7be1@nixpkgs.nixlore.dev>
References: <120723@nixpkgs.nixlore.dev> <120723.patch.5bf7ee0a7be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120723#discussion_r621175852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
> @@ -2,7 +2,7 @@
>  
>  assert jdk != null;
>  
> -let version = "3.6.3"; in
> +let version = "3.8.1"; in
>  stdenv.mkDerivation rec {
>    pname = "apache-maven";
>    inherit version;

```suggestion
stdenv.mkDerivation rec {
  pname = "apache-maven";
  version = "3.8.1";
```
