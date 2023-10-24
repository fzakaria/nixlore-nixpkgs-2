From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_seahub_9.0.10_=E2=86=92_11.0.0?=
Date: Tue, 24 Oct 2023 16:48:01 +0000
Message-ID: <258719.c1777633661@nixpkgs.nixlore.dev>
In-Reply-To: <258719@nixpkgs.nixlore.dev>
References: <258719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258719#issuecomment-1777633661
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that version 11 is still in beta (according to the download page, their tags cannot really be trusted).
Also note that there is a PR to update to 10: https://github.com/NixOS/nixpkgs/pull/249523

> In case that amount of work helps maintainers, please let me know and I can push my branch somewhere or open a draft PR against nixpkgs.

Thank you for that, that would be super helpful :pray: 

> EDIT: if maintainers find themselves too busy at this moment, I could put in some more time and try to work the database migration out by myself and get a PR out for review.

I can't promise anything but having a PR we can discuss would definitely be a first step. The update process is fairly barebone: we [execute specific sql scripts](https://github.com/NixOS/nixpkgs/pull/249523/files#diff-572c464e17125d710f133a40a49ea350572f4a9a2a23c3ab3c571f6ca1fcb98bR229-R230).
