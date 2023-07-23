From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cling is packaged in a way that makes it slightly inconvenient to work with an external clang
Date: Sun, 23 Jul 2023 04:37:11 +0000
Message-ID: <107970.c1646744315@nixpkgs.nixlore.dev>
In-Reply-To: <107970@nixpkgs.nixlore.dev>
References: <107970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107970#issuecomment-1646744315
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries @RaitoBezarius , I understood there was a release crunch going on. Thanks for being a release manager!

I'd like to understand the workflow that you prefer though. It seems to me that I could constantly force-push a single squashed commit in the desired format, but that would be weird for my reviewers when working through an extended review process, as tends to happen on a package as tricky as Cling. I've always used a workflow where you push your progress commit by commit, so it's easy for reviewers to see what's changed, and then once everyone agrees it's ready then the author or the committer can do the squash. But if another way is preferred on Nixpkgs I'd like to know about it.
