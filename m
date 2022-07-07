From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] docutils: 0.18.1 -> 0.19
Date: Thu, 07 Jul 2022 15:24:18 +0000
Message-ID: <180493.c1177786712@nixpkgs.nixlore.dev>
In-Reply-To: <180493@nixpkgs.nixlore.dev>
References: <180493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180493#issuecomment-1177786712
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bot tried to rebase onto `staging`, which failed, then went ahead to create the PR.

Yes, this is basically correct! I was working last night to make the bot more robust to crashes, but I accidentally disabled the part of the code where it always bases its changes on the merge-base between staging and master. It is a bug that it targeted staging in that case.

It should be fixed now, so I'll close this. Sorry about the message spam!
