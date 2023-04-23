From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: fix build failure
Date: Sun, 23 Apr 2023 23:01:35 +0000
Message-ID: <227493.rc1174666970@nixpkgs.nixlore.dev>
In-Reply-To: <227493.patch.9e6bee45ebb6@nixpkgs.nixlore.dev>
References: <227493@nixpkgs.nixlore.dev> <227493.patch.9e6bee45ebb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227493#discussion_r1174666970
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xpdf/cmake_version.patch b/pkgs/applications/misc/xpdf/cmake_version.patch
> @@ -8,7 +8,7 @@ https://cmake.org/cmake/help/v3.10/command/cmake_minimum_required.html
>   #
>   #========================================================================
>   
> --cmake_minimum_required(VERSION 2.8.8)
> +-cmake_minimum_required(VERSION 2.8.12)

This is too short to deserve a file. What about `substituteInPlace`?
