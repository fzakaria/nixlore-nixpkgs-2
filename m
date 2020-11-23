From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09, staging] glibc: fix CVE-2020-6096
Date: Mon, 23 Nov 2020 17:03:35 +0000
Message-ID: <104685.rc528859789@nixpkgs.nixlore.dev>
In-Reply-To: <104685.rc528848333@nixpkgs.nixlore.dev>
References: <104685@nixpkgs.nixlore.dev> <104685.rc528848333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104685#discussion_r528859789
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -115,6 +115,8 @@ stdenv.mkDerivation ({
>        ./fix-x64-abi.patch
>        ./2.30-cve-2020-1752.patch
>        ./2.31-cve-2020-10029.patch
> +      ./2.31-cve-2020-6096.0.patch
> +      ./2.31-cve-2020-6096.1.patch

Yes, instructions in common.nix states to download them directly as they're a part of the bootstrap process:

https://github.com/NixOS/nixpkgs/blob/31487784f9ae66e715b2df1e7727119890d05a39/pkgs/development/libraries/glibc/common.nix#L20-L23
