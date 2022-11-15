From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 10:00:20 +0000
Message-ID: <189977.rc1022583300@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011948586@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011948586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022583300
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/patches/llbuild-cmake-disable-rpath.patch b/pkgs/development/compilers/swift/swiftpm/patches/llbuild-cmake-disable-rpath.patch
> @@ -0,0 +1,14 @@
> +Specifying `-platform_version` targeting macos before 10.15 causes cctools ld

I believe so, yes, though I can no longer find the exact code in cctools that causes this behavior. I discovered this by testing various `ld` invocations.
