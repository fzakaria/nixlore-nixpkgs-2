From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling Clang_12 for aarch64
Date: Thu, 07 Oct 2021 06:18:20 +0000
Message-ID: <140813.c937484528@nixpkgs.nixlore.dev>
In-Reply-To: <140813@nixpkgs.nixlore.dev>
References: <140813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140813#issuecomment-937484528
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm works (unstable), but haven't tried clang yet. This always requires you to build it yourself, since the cache doesn't contain (much) cross-compiled packages.

See also https://nixpk.gs/pr-tracker.html?pr=136923 for the llvm package.
