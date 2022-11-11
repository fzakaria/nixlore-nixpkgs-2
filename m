From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686 Clang Cross Compilation fixes: Tracker
Date: Fri, 11 Nov 2022 09:30:49 +0000
Message-ID: <195967.c1311451003@nixpkgs.nixlore.dev>
In-Reply-To: <195967@nixpkgs.nixlore.dev>
References: <195967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195967#issuecomment-1311451003
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @peperunas, I've looked through a few of these PRs now, and I've found that most of them are missing detailed explanations for the changes in the commit message bodies.  This makes it difficult for reviewers to understand why the changes are required, and it means that if something goes wrong with one of the changes (e.g. https://github.com/NixOS/nixpkgs/pull/200587) it's more likely to get reverted rather than fixed, as it's difficult for the person who notices the changes to try to fix it if they don't know how they should be testing they haven't broken your use case.

(When adding these explanations, please make sure they're in the commit message bodies rather than just the PR comments, so that they show up in `git log` etc.)
