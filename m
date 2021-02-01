From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 01 Feb 2021 07:07:05 +0000
Message-ID: <105026.c770625191@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-770625191
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple carries this commit in their LLVM fork:

* https://github.com/apple/llvm-project/commit/6be6e117b4aa5c593f93a23e97125cfef40769fc

It's in `swift-5.3.2-RELEASE`, which [according to wikipedia](https://en.wikipedia.org/wiki/Xcode#Xcode_7.0_-_12.x_(since_Free_On-Device_Development)) matches `Apple clang version 12.0.0 (clang-1200.0.32.29)`, which is what I have from developer tools provided by Apple.

I'm all for the latest toolchain, but if it doesn't work for some reason, I think it's fair game to cherry-pick this commit too.
