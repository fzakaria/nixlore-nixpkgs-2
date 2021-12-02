From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Thu, 02 Dec 2021 11:06:39 +0000
Message-ID: <148235.c984525047@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235#issuecomment-984525047
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew. First of all, I really appreciate that you're putting effort into making vs code extensions better. It's a complicated topic with no optimal solution in the past yet, I believe. But if this PR is the way to go, I'll have to remove myself from the maintainers list. 

Why:

Mainly because there is a lot of C code in there which I don't understand. Which means that if it breaks, I don't know who will fix it. Maybe you, but who else if you're not available? Upstream vscode development is impossible to predict, so I assume that breakage is likely when vscode changes.

Why do I not understand this C code? This is probably to a large extent because I haven't done much C programming. Is it really necessary to write this in C, or is there maybe a shell workaround?

But I think there are some other aspects that might improve the situation:

* You've basically written a small C library that solves some specific problem. Tbh I don't understand what your solution is, and it's not clear from just reading through the code. How about making it a separate library. In the process, improve the following:
* Is your library specific to this problem, or does it solve a general problem?
* Can you document?
* Can you test?
* Can you explain the general motivation and solution sketch in a readme?

But honestly, someone with much more C knowledge than me has to comment.
