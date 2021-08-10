From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] custom-sysroot: replace preferLocalBuild with runCommandLocal
Date: Tue, 10 Aug 2021 12:36:33 +0000
Message-ID: <133195.c895991593@nixpkgs.nixlore.dev>
In-Reply-To: <133195@nixpkgs.nixlore.dev>
References: <133195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133195#issuecomment-895991593
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit still doesn't state any motivation. I see that the issue is about listing phases. Please explain why this change is related to this issue. 

A good commit message tells the reviewer everything they need to know about the change.

Why is this better? What problem does it solve? Are there alternatives?

I really like the way the kernel folks describe it: https://www.kernel.org/doc/html/latest/process/submitting-patches.html#describe-your-changes

I don't mean to devalue your change but to encourage you to write a concise commit message once that avoid a bunch of research and guessing from others. Think about a case where you come across that change (and it caused issues) wouldn't it be great to see why that was done instead of having to read plenty of other resources?
