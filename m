From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 02:45:55 +0000
Message-ID: <201798.c1321019613@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1321019613
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright - I got it to build from source! It was similar to the [tokenizer example][1]. Since a new version was also released since the last commit, I also updated the version and pushed a new commit, rather than squashing, for posterity of the original work done with the deb.

There's a fair amount of pinning going on here. I started making an `update.sh` script to automate all of the ceremony of pulling out the pythonhosted.org dependencies, but eventually lost steam. This would be pretty much necessary for a sustainable package update workflow.

[1]: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#examples-examples
