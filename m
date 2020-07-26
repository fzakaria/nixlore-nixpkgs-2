From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.17.3 -> 3.18.0
Date: Sun, 26 Jul 2020 08:13:22 +0000
Message-ID: <93886.rc460495772@nixpkgs.nixlore.dev>
In-Reply-To: <93886.patch.b3e08c668f67@nixpkgs.nixlore.dev>
References: <93886@nixpkgs.nixlore.dev> <93886.patch.b3e08c668f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93886#discussion_r460495772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/application-services.patch b/pkgs/development/tools/build-managers/cmake/application-services.patch
> @@ -32,29 +27,18 @@ index e353a37..b06f842 100644
> [...]
> -index e505bdd..f45557d 100644
> ---- a/Utilities/cmlibuv/src/unix/darwin-proctitle.c
> -+++ b/Utilities/cmlibuv/src/unix/darwin-proctitle.c
> -@@ -30,7 +30,6 @@
> -
> - #if !TARGET_OS_IPHONE
> - # include <CoreFoundation/CoreFoundation.h>
> --# include <ApplicationServices/ApplicationServices.h>

:heavy_check_mark:  Looks okay, the include that we were removing was removed upstream. https://github.com/Kitware/CMake/commit/efdd451f4bbf704097c95d6ca8cfd8f27cd3e87d#diff-d6237ec098029ab7339bb993e7ce5d68
