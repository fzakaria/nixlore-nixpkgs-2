From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC in pkgsCross.armhf-embedded does not build
Date: Thu, 28 Jan 2021 10:54:30 +0000
Message-ID: <96921.c768970730@nixpkgs.nixlore.dev>
In-Reply-To: <96921@nixpkgs.nixlore.dev>
References: <96921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96921#issuecomment-768970730
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing whether that patch would apply to newer versions, I have come to the conclusion that the patch is not even applied in our situation, because `hostPlatform == buildPlatform`. I think the breakage has to do with updating `gccFun` from `gcc7` to `gcc8`.
