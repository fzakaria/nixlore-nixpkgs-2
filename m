From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Fri, 26 Mar 2021 08:43:12 +0000
Message-ID: <117512.c808042585@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-808042585
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ntamas We don't install it into a temporary directory. The only problem is that `CMAKE_INSTALL_PREFIX` is already a part of e.g. `CMAKE_INSTALL_LIBDIR`. Hence the `/nix/store/dybiry1yagfscc5zrv19yjidhgfwxm2a-igraph-0.9.1` part appears twice in the path.
