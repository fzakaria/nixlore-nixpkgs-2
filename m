From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_20: 1.20.4 -> 1.20.5
Date: Thu, 15 Jun 2023 19:15:08 +0000
Message-ID: <237957.c1593594424@nixpkgs.nixlore.dev>
In-Reply-To: <237957@nixpkgs.nixlore.dev>
References: <237957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237957#issuecomment-1593594424
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Updates to packages that a lot of otther packages depend on need to go to the staging branch first, since all these reverse-dependencies have to be rebuilt and merging into master would block the unstable channel until all these rebuilds have been done.

A pull request #236359 for go-1.20.5 has already been merged into staging and will land in master with #237233, which should be merged into master in the fext week or so.

Thanks for contributing :)
