From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 13 Sep 2023 23:15:44 +0000
Message-ID: <224881.rc1325160833@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1323897716@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1323897716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1325160833
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pihole-adminlte/default.nix b/pkgs/servers/pihole-adminlte/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, lib, fetchFromGitHub, php, pihole, pihole-ftl, procps }:
> +
> +stdenv.mkDerivation rec {

Also wasn't aware of this pattern, thanks
