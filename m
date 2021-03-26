From: "ntamas" <ntamas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Fri, 26 Mar 2021 08:48:56 +0000
Message-ID: <117512.c808045689@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-808045689
X-GitHub-Login: ntamas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system `${CMAKE_INSTALL_LIBDIR}` is a relative path (`lib` or `lib64`) so it has to be prefixed. The same applies to `${CMAKE_INSTALL_INCLUDEDIR}` (it resolves to `include` on my machine). Are you overriding `${CMAKE_INSTALL_LIBDIR}` somewhere in the build process or is this the default behaviour of CMake on NixOS?
