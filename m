From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 01 Aug 2025 12:49:48 +0000
Message-ID: <146608.c3144475940@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3144475940
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're starting off with a simple hook that only runs treefmt, then I suspect the CI team will be happy to help maintain it. At least, I don't object. But if @l0b0 is happy to be listed as a git hooks maintainer that's even better.

I'd be happy to maintain `.pre-commit-config.yaml`, which I've already used in 10+ projects. (If we go with pre-commit, I want to avoid spending any time bikeshedding this. If people demand supporting many different workflows, or any features pre-commit doesn't provide by default, then I'm out.)

I've only started using treefmt this week, so I'm not qualified to configure or maintain it to the standard I would expect from nixpkgs. To be clear, I have no opinion on which one is more appropriate for nixpkgs, and I'd be happy using anything which improves on the current situation.
