From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document reverting
Date: Fri, 27 Aug 2021 10:54:55 +0000
Message-ID: <135827.c907115168@nixpkgs.nixlore.dev>
In-Reply-To: <135827@nixpkgs.nixlore.dev>
References: <135827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135827#issuecomment-907115168
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the commit message should **always** state why the commit was reverted (that e.g. also makes it clear what has to be fixed and tested when trying to re-land that change). Personally I'd like to make that a requirement when we document this process. The commit message should also always contain the "This reverts commit $COMMIT_SHA" line (unless it reverts multiple commits in which case a range would be nice).

Examples of reverts that LGTM: e721776cbbaeedf7d7da434fba5845f2d81685b4 bd57a30d1ba907783e73fe1d887bf62b8a7c1760 6d4c440f801a96a19795ee6d04189385f39fc0d3 4bd38c330fc6dace1f45a29bbc7f5c64b22fffdb 15d761a525a025de0680b62e8ab79a9d183f313d
