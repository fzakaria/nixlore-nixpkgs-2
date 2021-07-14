From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XEmbed tray icons on MATE became broken
Date: Wed, 14 Jul 2021 21:30:03 +0000
Message-ID: <122053.c880223419@nixpkgs.nixlore.dev>
In-Reply-To: <122053@nixpkgs.nixlore.dev>
References: <122053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122053#issuecomment-880223419
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you said cimg is the culprit 

At first I thought it was `cimg` because it has been changed between those two revisions I have mentioned. But now I am not sure. There were too much changes in the repository almost at the same time. And it seems that some of the changes were done without a PR, and because of that I cannot be sure that `cimg` update was the culprit. I have tested only revisions between PRs. I have tried to git bissect, but it would take too much time to finish and I have aborted. And again my git knowledge is not that great.

The help of someone more knowledgeable on git with a more powerful machine to test the revisions would be welcome, I think.
