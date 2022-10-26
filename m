From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Wed, 26 Oct 2022 20:48:03 +0000
Message-ID: <197445.rc1006173063@nixpkgs.nixlore.dev>
In-Reply-To: <197445.rc1002789972@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.rc1002789972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1006173063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rpki-arin-tal/default.nix b/pkgs/tools/networking/rpki-arin-tal/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchurl, writeScript, bash }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rpki-arin-tal";
> +  version = "1.0";
> +
> +  src = fetchurl {
> +    url = "https://www.arin.net/resources/manage/rpki/arin.tal";

> Too lazy to spell out what you see?

Yes, like always.

---

The URL is unversioned and could break over time. To prevent that we can use web.archive.org.
