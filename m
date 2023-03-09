From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add in a missing check dep
Date: Thu, 09 Mar 2023 19:25:08 +0000
Message-ID: <218865.c1462647161@nixpkgs.nixlore.dev>
In-Reply-To: <218865@nixpkgs.nixlore.dev>
References: <218865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218865#issuecomment-1462647161
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to confirm: are these changes intentionally not backported to `llvmPackages_5`? I haven't tried running the test suite to verify but [a quick peek](https://github.com/llvm/llvm-project/blob/c8574de3a93500aba613856189516ad3c2ffac8f/llvm/utils/lit/lit/util.py#L352) suggests that the dep was present in `lit` even then.

It was intentional, as in my testing it didn't emit the warning message.  I could try testing if the actual number of tests run changes.
