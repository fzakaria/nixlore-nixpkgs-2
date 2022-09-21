From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin 6.12 failed to build
Date: Wed, 21 Sep 2022 13:59:43 +0000
Message-ID: <191511.c1253754677@nixpkgs.nixlore.dev>
In-Reply-To: <191511@nixpkgs.nixlore.dev>
References: <191511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191511#issuecomment-1253754677
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I do it, is to maintain my own fork of `master` and cherry-pick PR's like that.

An older version will not work, because they will run into similar errors. You could only run an older version of `nixpkgs`. This is a problem due to updated dependencies in nixpkgs.
I re-requested an review from @SuperSandro2000 and/or maybe someone else has time to review/commit the PR.
