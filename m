From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Mon, 15 Feb 2021 07:42:31 +0000
Message-ID: <113122.c779019769@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#issuecomment-779019769
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns I'm not sure what it means to build pkgsCross.aarch64-android-prebuilt.stdenv.cc. What are you expecting to get?

You can try building e.g. zlib: pkgsCross.aarch64-android-prebuilt.zlib
