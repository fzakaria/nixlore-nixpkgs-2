From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: define default C&C++ versions for compilers
Date: Fri, 22 Sep 2023 18:29:09 +0000
Message-ID: <255979.c1731871511@nixpkgs.nixlore.dev>
In-Reply-To: <255979@nixpkgs.nixlore.dev>
References: <255979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255979#issuecomment-1731871511
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This whole issue looks like a CMake problem IMHO.

It looks like these project should be using [this CMake feature](https://cmake.org/cmake/help/latest/manual/cmake-compile-features.7.html#requiring-language-standards).

Try patching the cmake file; if it works, send it upstream.
