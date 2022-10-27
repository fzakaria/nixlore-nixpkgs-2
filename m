From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alkalami, Ruwudu: init at 2.000
Date: Thu, 27 Oct 2022 20:55:27 +0000
Message-ID: <198027.rc1007367131@nixpkgs.nixlore.dev>
In-Reply-To: <198027.rc1006746373@nixpkgs.nixlore.dev>
References: <198027@nixpkgs.nixlore.dev> <198027.rc1006746373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198027#discussion_r1007367131
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/alkalami/default.nix b/pkgs/data/fonts/alkalami/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchzip }:
> +
> +let version = "2.000"; in
> +
> +fetchzip rec {

> Specially because since this lacks the `pname` and `version` attributes, this will probably break some of the tooling we have.

Supersandro fixed it already. Nowadays fetchzip supports pname & version.
