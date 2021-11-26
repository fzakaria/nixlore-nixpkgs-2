From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Python: further migrate packages from 2 to 3
Date: Fri, 26 Nov 2021 07:07:22 +0000
Message-ID: <131719.c979740898@nixpkgs.nixlore.dev>
In-Reply-To: <131719@nixpkgs.nixlore.dev>
References: <131719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131719#issuecomment-979740898
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appleseed.studio still depends on [python2](https://github.com/appleseedhq/appleseed/blob/015adb503af58cb80103e0c3ddeefc20d99d204f/src/appleseed.studio/CMakeLists.txt#L37) and there is an open issue for [python3](https://github.com/appleseedhq/appleseed/issues/2817) support.
However, freebsd ports successfully migrated to python3 with these [set of patches](https://svnweb.freebsd.org/ports/head/graphics/appleseed/files/). It's a bit non-trivial though. Tagging appleseed maintainer @hodapp
