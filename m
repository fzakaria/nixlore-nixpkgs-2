From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlftpfs: fix sandboxed builds on darwin
Date: Mon, 17 May 2021 17:42:14 +0000
Message-ID: <123133.rc633730829@nixpkgs.nixlore.dev>
In-Reply-To: <123133.rc633725929@nixpkgs.nixlore.dev>
References: <123133@nixpkgs.nixlore.dev> <123133.rc633725929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123133#discussion_r633730829
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/curlftpfs/default.nix b/pkgs/tools/filesystems/curlftpfs/default.nix
> @@ -2,10 +2,19 @@
>  
>  stdenv.mkDerivation {
>    name = "curlftpfs-0.9.2";

Fixed.
