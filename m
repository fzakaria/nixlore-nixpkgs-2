From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] NTFS-3G and PROGS security fixes update
Date: Fri, 03 Sep 2021 11:27:52 +0000
Message-ID: <136536.rc701816062@nixpkgs.nixlore.dev>
In-Reply-To: <136536.patch.6647b720f7fd@nixpkgs.nixlore.dev>
References: <136536@nixpkgs.nixlore.dev> <136536.patch.6647b720f7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136536#discussion_r701816062
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
> @@ -5,7 +5,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ntfs3g";
> -  version = "2017.3.23";
> +  version = "2021.8.22";

Oh wow. this went really ouf-of-date.
