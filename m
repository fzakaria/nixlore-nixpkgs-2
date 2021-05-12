From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Wed, 12 May 2021 14:09:23 +0000
Message-ID: <122665.c839803800@nixpkgs.nixlore.dev>
In-Reply-To: <122665@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#issuecomment-839803800
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for doing this via email I don't have access to my github at this time.

On Tue, May 11, 2021 at 10:42:55PM -0300, J. Neto wrote:
>+diff --git a/cmake/Modules/FindClang.cmake b/cmake/Modules/FindClang.cmake
>+index c0bafdf..6ab263e 100644
>+-set(CLANG_RESOURCE_DIR ${LLVM_INSTALL_PREFIX}/lib/clang/${LLVM_PACKAGE_VERSION})
>++set(CLANG_RESOURCE_DIR @LLVM_INSTALL_PREFIX@/lib/clang/${LLVM_PACKAGE_VERSION})

do we need a patch here? can cmake get LLVM_INSTALL_PREFIX from the
environment or from a pass variable somehow?
