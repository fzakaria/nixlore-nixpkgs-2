From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdevelop: use LLVM 10
Date: Fri, 29 May 2020 12:11:18 +0000
Message-ID: <89100.c635938605@nixpkgs.nixlore.dev>
In-Reply-To: <89100@nixpkgs.nixlore.dev>
References: <89100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89100#issuecomment-635938605
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use KDevelop in my day job and it works better with this change than without it. Getting KDevelop to correctly highlight the C++ code at my workplace has always been a struggle, perhaps especially since I switched to NixOS, and it's still not perfect right now, so I can't say for completely certain whether the effects of the LLVM upgrade are 100% positive. In that respect I can only point again to the fact that there is an open bug report whose resolution is "don't use LLVM 7", and that upstream themselves use LLVM 10 in their AppImage, which I assume would mean that they have tested it extensively enough.

They also seem to have skipped over LLVM 7 entirely, suggesting it might be a uniquely bad version to use: https://cgit.kde.org/kdevelop.git/commit/appimage/Dockerfile?h=5.5&id=1a68e1e97bdbaf81c714dd11a3da9c06d4d84b4a
