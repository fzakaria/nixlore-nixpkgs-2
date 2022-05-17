From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Tue, 17 May 2022 22:47:48 +0000
Message-ID: <117065.c1129394143@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-1129394143
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to my previous comment: As a quick-and-dirty test, I removed `.pythonForBuild` from the two lines at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/default.nix#L12-L13; after that, the approach in https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-805257626 works with no conflicts. This is clearly not a solution because of cross-compilation, but hopefully it is a useful observation anyway.
