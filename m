From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Tue, 05 Aug 2025 14:27:41 +0000
Message-ID: <146608.c3155464795@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-3155464795
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd personally trust pre-commit here, because the tool went through many iterations over the years, so the experiernce you get isn't some random guys opinion :)

In general it's better to be explicit about squashing things into a commit, but if you want to roll your own solutions that's okay.

I'd still like if someone makes the hook installation optional as Robert attempted in https://github.com/cachix/git-hooks.nix/pull/261
