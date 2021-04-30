From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically formatting nixpkgs
Date: Fri, 30 Apr 2021 16:42:29 +0000
Message-ID: <120832.c830219935@nixpkgs.nixlore.dev>
In-Reply-To: <120832@nixpkgs.nixlore.dev>
References: <120832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120832#issuecomment-830219935
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess if the strategy is to format all files, waiting until branchoff is also fine. There's just more risk of delaying a release if a regression gets introduced. And changes of that scale make it difficult to capture regressions. Which is why I had a preference to do it before zhf.

But if the refactoring is done on another branch, and we're confident about it, then I'm okay with that as well.
