From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vulkan-sdk: 1.3.236.0 -> 1.3.239.0
Date: Mon, 30 Jan 2023 21:51:03 +0000
Message-ID: <213631.c1409404626@nixpkgs.nixlore.dev>
In-Reply-To: <213631@nixpkgs.nixlore.dev>
References: <213631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213631#issuecomment-1409404626
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After digging further, it looks like the failure is caused by https://github.com/KhronosGroup/glslang/pull/3086. It checks for Apple’s Clang as `AppleClang`, but `CMAKE_CXX_COMPILER_ID` in nixpkgs is just `Clang`.
