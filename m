From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: hide darwin jobs in hydra-report.hs
Date: Sun, 26 Mar 2023 12:01:17 +0000
Message-ID: <223042.r1358004842@nixpkgs.nixlore.dev>
In-Reply-To: <223042@nixpkgs.nixlore.dev>
References: <223042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223042#pullrequestreview-1358004842
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Excellent! I enjoyed every commit and have nothing to complain about.

I wonder, a bit, whether there is any structure of how things are ordered in this file. e.g. you define the OS type after functions which use it. But I am only bringing this up so that my review is not too boring …

I think we can merge this as is. Next step would be to decide whether and how we change the maintained and mergeable job. Having them as failed in the report without any failed jobs listed next to them is unsatisfying.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
