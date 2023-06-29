From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 15:39:00 +0000
Message-ID: <240433.rc1246813379@nixpkgs.nixlore.dev>
In-Reply-To: <240433.r1505558421@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.r1505558421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1246813379
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch b/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch
> @@ -0,0 +1,157 @@
> +--- a/CoreFoundation/CMakeLists.txt	1969-12-31 19:00:01.000000000 -0500
> ++++ b/CoreFoundation/CMakeLists.txt	2023-06-10 08:47:42.512514941 -0400

I can't tell for sure, but some of this patch feels unrelated to ICU and instead fixes CMakeLists for compatibility reasons. If that is the case, is it possible to break it up into two for clarity?
