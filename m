From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpdf: fix build failure
Date: Wed, 26 Apr 2023 12:23:29 +0000
Message-ID: <227493.rc1177795817@nixpkgs.nixlore.dev>
In-Reply-To: <227493.rc1174666970@nixpkgs.nixlore.dev>
References: <227493@nixpkgs.nixlore.dev> <227493.rc1174666970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227493#discussion_r1177795817
X-GitHub-Login: arkivm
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

fixed
