From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Wed, 30 Sep 2020 13:33:37 +0000
Message-ID: <94345.rc497512744@nixpkgs.nixlore.dev>
In-Reply-To: <94345.patch.ec0f69b0a907@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev> <94345.patch.ec0f69b0a907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#discussion_r497512744
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/chruby-fish/default.nix b/pkgs/development/tools/misc/chruby-fish/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchFromGitHub, chruby }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "chruby-fish";
> +

```suggestion
```
