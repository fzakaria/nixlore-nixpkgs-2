From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-review.x86_64-darwin fails to build, blocking unstable
Date: Mon, 25 Jan 2021 09:58:53 +0000
Message-ID: <110750.c766698184@nixpkgs.nixlore.dev>
In-Reply-To: <110750@nixpkgs.nixlore.dev>
References: <110750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110750#issuecomment-766698184
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/110740 is a partial fix (fixes the build phase) but nixUnstable still fails during the checkPhase.

Edit: tried it again and nixUnstable + nixpkgs-review built successfully? Maybe a test is flaky?
