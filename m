From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Wed, 07 Feb 2024 17:54:54 +0000
Message-ID: <258392.rc1481873122@nixpkgs.nixlore.dev>
In-Reply-To: <258392.rc1481836351@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.rc1481836351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1481873122
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/0001-eigen-allow-dependency-injection.patch b/pkgs/development/libraries/onnxruntime/0001-eigen-allow-dependency-injection.patch

I wonder if we should just `fetchpatch` from vcpkg or conan, because (again) they are working in the same direction: https://github.com/conan-io/conan-center-index/blob/b362f2bb9f266d8f4cf9a5520a0c2977ed9f2500/recipes/onnxruntime/all/patches/1.16.0-0001-cmake-dependencies.patch#L24
