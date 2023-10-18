From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: work around clang check
Date: Wed, 18 Oct 2023 11:13:09 +0000
Message-ID: <253031.c1768228413@nixpkgs.nixlore.dev>
In-Reply-To: <253031@nixpkgs.nixlore.dev>
References: <253031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253031#issuecomment-1768228413
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m building a cross to Linux now using this PR on my clang 16 branch. I’ll report back when it’s done. I can’t test cross to Darwin (even from Darwin) because it’s not supported by upstream Python (see https://github.com/python/cpython/issues/90905).
