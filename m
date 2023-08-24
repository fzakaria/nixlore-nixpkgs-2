From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parsec-bin: update runtime dependencies
Date: Thu, 24 Aug 2023 10:39:40 +0000
Message-ID: <248744.c1691437732@nixpkgs.nixlore.dev>
In-Reply-To: <248744@nixpkgs.nixlore.dev>
References: <248744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248744#issuecomment-1691437732
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the unoficial Discord we today realized that there is also a shared object in `~/.parsec` that might refer to invalid store paths over time.

A user had the problem that parsecd didn't work for their user who used it before, but it started as a different user, which did not have had that shared object before.

Do you think you can tackle that issue somehow in this PR, by blindly copying over shared objects from the skeleton folders or avoiding the necessity to copy by providing the skeleton in the `RPATH`/`LD_LIBRARY_PATH`?

I do not use this software myself, though found this issue because we had that topic in the chat just a couple of minutes ago.

This is not a formal review, but a regular question, but I'd by happy to get you through the review process either way after you quickly replied here.
