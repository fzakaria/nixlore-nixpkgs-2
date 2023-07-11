From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: remove Darwin special-casing
Date: Tue, 11 Jul 2023 02:18:27 +0000
Message-ID: <242749.c1629999673@nixpkgs.nixlore.dev>
In-Reply-To: <242749@nixpkgs.nixlore.dev>
References: <242749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242749#issuecomment-1629999673
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for clarity, what specifically changed that causes the failure not to occur anymore? Or can you not pin it down to the massive amount of work being put into the LLVM bump?

I can’t say, unfortunately. I was looking to bump the bootstrap version for the clang 16 bump when I found the old issue and the commit from @thefloweringash’s repo. I applied it to current nixpkgs, and it still works. I assume it’s a combination of improvements in the LLVM environment and Darwin packaging that resolved the missing symbol issue.
