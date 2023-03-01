From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: slstatus
Date: Wed, 01 Mar 2023 07:37:31 +0000
Message-ID: <218899.c1449489394@nixpkgs.nixlore.dev>
In-Reply-To: <218899@nixpkgs.nixlore.dev>
References: <218899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218899#issuecomment-1449489394
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be sufficient to add a semicolon after the preBuild's `cp`
command or, imho even better, merge these two strings into a multi-line
string with a line break in between.

Sorry for missing this during the PR review. I'll try to create a patch
and PR later this evening (CET).
