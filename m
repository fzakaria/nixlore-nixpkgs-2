From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] grpc: override abseil to use same std=c++14 version
Date: Fri, 08 Apr 2022 13:02:12 +0000
Message-ID: <167129.c1092835945@nixpkgs.nixlore.dev>
In-Reply-To: <167129@nixpkgs.nixlore.dev>
References: <167129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167129#issuecomment-1092835945
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's effectively dead code at this point, since we are defaulting to LLVM 11 or newer for everything but FreeBSD. On FreeBSD it's impossible to reach that point because `cmake` doesn't build anyway. So that shouldn't be a blocking concern for this PR and that code can probably be cleaned up.
