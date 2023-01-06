From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.21.1ubuntu2.1 -> 1.21.21ubuntu1
Date: Fri, 06 Jan 2023 23:04:03 +0000
Message-ID: <198859.rc1063867637@nixpkgs.nixlore.dev>
In-Reply-To: <198859.patch.493cf90d16a1@nixpkgs.nixlore.dev>
References: <198859@nixpkgs.nixlore.dev> <198859.patch.493cf90d16a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198859#discussion_r1063867637
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
> @@ -4,11 +4,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "dpkg";
> -  version = "1.21.1ubuntu2.1";
> +  version = "1.21.9ubuntu1";

Since the time this PR was opened dpkg 1.21.17 was released.

https://salsa.debian.org/dpkg-team/dpkg/-/blob/1.21.17/debian/changelog
