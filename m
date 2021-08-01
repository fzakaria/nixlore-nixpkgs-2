From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] upgrade msbuild and fix omnisharp-roslyn
Date: Sun, 01 Aug 2021 11:48:00 +0000
Message-ID: <132165.c890504891@nixpkgs.nixlore.dev>
In-Reply-To: <132165@nixpkgs.nixlore.dev>
References: <132165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132165#issuecomment-890504891
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated my test project to use the changes of this PR: https://github.com/felschr/omnisharp-nix-issue
I was also able to remove quite a bit of omnisharp & dotnet configuration that was apparently unnecessary.
omnisharp is finally working for me, at least on this project. I'm gonna try using it on a more complex project next week and report back.
