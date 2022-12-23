From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-22.11 - iteration 2 - 2022-12-19
Date: Fri, 23 Dec 2022 19:49:21 +0000
Message-ID: <206838.rc1056625319@nixpkgs.nixlore.dev>
In-Reply-To: <206838.rc1056232289@nixpkgs.nixlore.dev>
References: <206838@nixpkgs.nixlore.dev> <206838.rc1056232289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206838#discussion_r1056625319
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-8x1EW0jmfihM8gZxfMFwq2PL5P1/eagnk7dyKF54/bs=";
>    };
>  
> +  patches = [
> +    ./3.39.4-autoconf-CVE-2022-46908.patch

I'd honestly be really, *really* surprised if someone was using this not even available on GitHub fork that includes a feature that was (AFAICT) upstreamed into SQLite.
