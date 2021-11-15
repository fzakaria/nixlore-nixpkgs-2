From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The commit for teleport 7.3.2 seems stuck
Date: Mon, 15 Nov 2021 23:25:40 +0000
Message-ID: <146175.c969433493@nixpkgs.nixlore.dev>
In-Reply-To: <146175@nixpkgs.nixlore.dev>
References: <146175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146175#issuecomment-969433493
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to last Thursday / Friday, we only had 1 Darwin builder for ofborg. Once we added more builders, we moved all the previously-queued builds to a backup queue so that ofborg could work on new PRs instead of on the old, queued PRs (the queue was in the 3000s). Not an ideal situation, but IMHO newer PRs are much more useful to have built than old ones.

So, essentially, this is a "known issue", but nothing is planned to be done at the moment.
