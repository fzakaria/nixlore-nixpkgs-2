From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uqm: fix build
Date: Sat, 19 Sep 2020 05:57:50 +0000
Message-ID: <97919.c695170048@nixpkgs.nixlore.dev>
In-Reply-To: <97919@nixpkgs.nixlore.dev>
References: <97919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97919#issuecomment-695170048
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse: Ah, thanks for pinging. You're correct that I didn't catch the `libping` issue since I'm usually just monitoring build failures and didn't do any tests at runtime.

@liff: What is the error you were getting about `libpng`? Using patchelf on something where the source code is available sounds wrong to me. Also, good catch on the debug build.
