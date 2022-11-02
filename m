From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 02 Nov 2022 15:29:02 +0000
Message-ID: <189977.rc1011945775@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.ece9224c8a6e@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.ece9224c8a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1011945775
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch b/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch
> @@ -0,0 +1,121 @@
> +Swiftpm may invoke clang, not clang++, to compile C++. Our cc-wrapper also

This seems to be a [recurring problem](https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-1066996296). Would a Clang wrapper that behaves like these build tools expect be hard to implement?
