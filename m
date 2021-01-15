From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC in pkgsCross.armhf-embedded does not build
Date: Fri, 15 Jan 2021 14:30:42 +0000
Message-ID: <96921.c760974837@nixpkgs.nixlore.dev>
In-Reply-To: <96921@nixpkgs.nixlore.dev>
References: <96921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96921#issuecomment-760974837
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this to 63de09eec3acc5d9d9985f3d2c01aebb3a525be5 being the first bad commit. Note that starting from gcc8 we are not disabling the selftests via 0900-remove-selftests.patch when cross-compiling anymore.
