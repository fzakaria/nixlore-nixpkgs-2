From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expat: 2.2.10 -> 2.4.1 (CVE-2013-0340)
Date: Wed, 09 Jun 2021 13:50:25 +0000
Message-ID: <124212.rc648321890@nixpkgs.nixlore.dev>
In-Reply-To: <124212.patch.b4bf80c411ba@nixpkgs.nixlore.dev>
References: <124212@nixpkgs.nixlore.dev> <124212.patch.b4bf80c411ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124212#discussion_r648321890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
> @@ -30,7 +29,7 @@ in stdenv.mkDerivation rec {
>    '';

Those patchShebangs can be combined.
