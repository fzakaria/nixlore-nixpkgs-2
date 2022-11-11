From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: ShellCheck trivial builder output
Date: Fri, 11 Nov 2022 04:35:11 +0000
Message-ID: <149934.c1311221046@nixpkgs.nixlore.dev>
In-Reply-To: <149934@nixpkgs.nixlore.dev>
References: <149934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149934#issuecomment-1311221046
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I just don't see this this approach moving forward. 

Adding `pkgs.shellcheck` all over the place in nixpkgs isn't a good idea. Closure, rebuilds, breakage makes it too problematic. 

It needs to be "external" check that we can run in PRs only e.g. add it to https://github.com/jtojnar/nixpkgs-hammering.

Actually already mentioned in https://github.com/jtojnar/nixpkgs-hammering/issues/1
