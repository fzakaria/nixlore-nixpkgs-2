From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] firefox: introduce nspr_latest, update nss_latest
Date: Tue, 10 Aug 2021 10:51:00 +0000
Message-ID: <133353.rc685907947@nixpkgs.nixlore.dev>
In-Reply-To: <133353.rc685903478@nixpkgs.nixlore.dev>
References: <133353@nixpkgs.nixlore.dev> <133353.rc685903478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133353#discussion_r685907947
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nspr/latest.nix b/pkgs/development/libraries/nspr/latest.nix
> @@ -0,0 +1,50 @@
> +{ lib, stdenv, fetchurl
> +, CoreServices ? null

Verbatim copy of the package from master. Also part of the stable package. I'd rather not change it in the port.
