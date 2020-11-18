From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: init at 0.6.6
Date: Wed, 18 Nov 2020 03:32:37 +0000
Message-ID: <102497.rc525736742@nixpkgs.nixlore.dev>
In-Reply-To: <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
References: <102497@nixpkgs.nixlore.dev> <102497.patch.9df15228fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102497#discussion_r525736742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, lib, fetchurl }:
> +let
> +  pname = "nuclear";
> +  version = "0.6.6";
> +  name = "${pname}-v${version}";

name is auto generated and should not contain the v before the version.
