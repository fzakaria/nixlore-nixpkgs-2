From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 23:23:03 +0000
Message-ID: <111405.rc567501462@nixpkgs.nixlore.dev>
In-Reply-To: <111405.rc567465639@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.rc567465639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567501462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomacro/default.nix b/pkgs/development/tools/gomacro/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gomacro";
> +  rev = "b4c3ab9b218fd12f22759354f4f3e37635828d1f";
> +  version = "20210131-${lib.strings.substring 0 7 rev}";

You can leave it like this. let in is not strictly required here.
