From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timewarrior: install bash completion
Date: Mon, 12 Jun 2023 14:21:13 +0000
Message-ID: <237359.r1475060869@nixpkgs.nixlore.dev>
In-Reply-To: <237359@nixpkgs.nixlore.dev>
References: <237359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237359#pullrequestreview-1475060869
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! :)

Can you please retitle your commit from
`timew: install bash completion` to 
`timewarrior: install bash completion`?

The part in front of the `:` should refer to the `pname`, not the executable name.
Our PR-CI (ofborg) parses commit messages to check what to build.
 
Thank you!

Note for other maintainers: The upstream [develop branch](https://github.com/GothenburgBitFactory/timewarrior/blob/develop/completion/timew.fish) (unreleased, [permalink](https://github.com/GothenburgBitFactory/timewarrior/blob/213798a29aef7ab8bc75234b65e51ec05eb1ca57/completion/timew.fish)) contains a `fish` completion file as well, that could be added to `installShellCompletion` next version bump.
