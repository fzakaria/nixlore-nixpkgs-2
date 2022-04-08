From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Fri, 08 Apr 2022 17:41:30 +0000
Message-ID: <137939.c1093126611@nixpkgs.nixlore.dev>
In-Reply-To: <137939@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#issuecomment-1093126611
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing this PR I noticed that mongodb no longer builds after a rebase on master. 

The reason seems to be https://jira.mongodb.org/browse/SERVER-59459

Fixes have already landed in all active mongodb branches, so updating to the latest patch versions fixes the issue:

- 4.2.19
- 4.4.13

I think it makes sense to add these updates in this PR to make it testable again.
