From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.lld: make sure llvm libunwind is passed
Date: Fri, 14 May 2021 18:51:45 +0000
Message-ID: <122866.c841435985@nixpkgs.nixlore.dev>
In-Reply-To: <122866@nixpkgs.nixlore.dev>
References: <122866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122866#issuecomment-841435985
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing; glad this is just using `libunwind.src`. It's still a very odd think for a linker to want, though. Perhaps we should raise an issue upstream?
