From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: quiet
Date: Thu, 22 Jun 2023 05:07:31 +0000
Message-ID: <213678.c1602016858@nixpkgs.nixlore.dev>
In-Reply-To: <213678@nixpkgs.nixlore.dev>
References: <213678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213678#issuecomment-1602016858
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that you have a big list, what about opening one PR and include all your wishes there? I believe it will be easier to track down.

Single issues are bite-sized and more discoverable; hence, the title scheme. From the title we can easily identify the type of issue and (for package requests) the subject package. This makes it very easy to prevent and identify duplicates and for contributors to link PRs. There have already been duplicate requests made because of this decision. Using a list creates an unnecessary burden on the issue author to keep track of which items have been met and which have not in order to mitigate the increased tracking burden on contributors. With a list, contributors are forced to iterate over the list asking the questions: 1. Is this already packaged? 2. Is there a duplicate issue? 3. Is there an open but unlinked pull request? Request lists are plainly more difficult to reason about. I dread to imagine a nixpkgs where everyone submits package request lists which may or may not overlap to an unknown degree. Considering that, I'd rather we reopen this (since quiet now has stable releases) and split https://github.com/NixOS/nixpkgs/issues/213735 into separate issues.
