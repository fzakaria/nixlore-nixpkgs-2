From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfshare: init at 2.0.0
Date: Thu, 20 May 2021 06:29:47 +0000
Message-ID: <123762.rc635801952@nixpkgs.nixlore.dev>
In-Reply-To: <123762.patch.bf0a5ffbf483@nixpkgs.nixlore.dev>
References: <123762@nixpkgs.nixlore.dev> <123762.patch.bf0a5ffbf483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123762#discussion_r635801952
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gfshare/default.nix b/pkgs/tools/security/gfshare/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchgit, autoreconfHook }: stdenv.mkDerivation {
> +  pname = "gfshare";
> +  version = "2.0.0";
> +
> +  src = fetchgit {
> +    url = "git://git.gitano.org.uk/libgfshare.git";
> +    rev = "da0566422af4e0ad5c9e17cfe21f563e4274338d";

 ```suggestion
    rev = version;
```
