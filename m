From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martian-mono: init at 0.9.1
Date: Fri, 30 Sep 2022 13:39:51 +0000
Message-ID: <193637.rc984606141@nixpkgs.nixlore.dev>
In-Reply-To: <193637.patch.d3afad859a14@nixpkgs.nixlore.dev>
References: <193637@nixpkgs.nixlore.dev> <193637.patch.d3afad859a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193637#discussion_r984606141
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/martian-mono/default.nix b/pkgs/data/fonts/martian-mono/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "martian-mono";
> +  version = "0.9.1";
> +
> +  src = fetchzip {

Perhaps use `fetchFromGitHub`?
