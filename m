From: "taiheng" <taiheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Fri, 13 Jun 2025 21:21:42 +0000
Message-ID: <256956.c2971711805@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-2971711805
X-GitHub-Login: taiheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, saw that this is blocking some other Mac/swift issues and was willing to try fixing some things.

I've rebased this branch on top of main in my fork here: https://github.com/taiheng/nixpkgs/tree/feat/swift-5.9

After fixing the swift-backtrace issue from https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-2028181177 had a few other issues come up but now it's stuck on importing XCTest.
