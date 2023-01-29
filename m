From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-llvm-cov: fix tests, mark broken as needed
Date: Sun, 29 Jan 2023 04:36:56 +0000
Message-ID: <197478.c1407559661@nixpkgs.nixlore.dev>
In-Reply-To: <197478@nixpkgs.nixlore.dev>
References: <197478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197478#issuecomment-1407559661
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reverting this back to 0.5.0 (which is the version this PR originally had the tests working on), and it throws the same error... 😕

Our e.g. LLVM version hasn't changed much since then, we still use 14 by default, not sure what else could be up.

Not really sure what could be up here. It seems like `llvm-profdata` can also throw that when the files exist, but aren't valid?

Upstream's CI works fine.

@taiki-e Do you happen to have any idea what could be up here, by chance? Thank you!
