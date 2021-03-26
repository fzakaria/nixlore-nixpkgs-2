From: "ntamas" <ntamas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Fri, 26 Mar 2021 08:51:22 +0000
Message-ID: <117512.c808046979@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-808046979
X-GitHub-Login: ntamas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, these variables are supposed to be populated by the [GNUInstallDirs](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html) CMake module, and it seems to provide two variants for each variable, one with a relative path and one with an absolute path (see [here](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html#result-variables)). The one with the absolute path should have `_FULL_` in its name.
