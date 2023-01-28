From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: box64 with dynarec fails to run almost anything and without dynarec not much more
Date: Sat, 28 Jan 2023 22:51:12 +0000
Message-ID: <213197.c1407505217@nixpkgs.nixlore.dev>
In-Reply-To: <213197@nixpkgs.nixlore.dev>
References: <213197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213197#issuecomment-1407505217
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I saw that `hello --version` was used in the tests, and so I was wondering if box64 was not somehow silently broken because this test was passing.

But yes, I spawned a "regular" ubuntu VM and built box64 from git and I have the exact same issues.

I think I just had unrealistic expectations because of the insane amount of work that went into rosetta2, wine and the like and was expecting box64 to be already similar.

I'll use binfmt/qemu for now but it's a great project to follow :)
