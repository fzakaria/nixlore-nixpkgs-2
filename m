From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8: fix dependencies
Date: Thu, 25 Jun 2020 19:27:25 +0000
Message-ID: <90366.c649773214@nixpkgs.nixlore.dev>
In-Reply-To: <90366@nixpkgs.nixlore.dev>
References: <90366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90366#issuecomment-649773214
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so am I right that we can ship a (partially) broken version to master from time to time if the fix requires big rebuilds or something else?

There's a reason why it's called unstable on the release channel. There's no gaurentee about breakages, both in APIs and builds.

Package updates to core libraries often break downstream packages. That's just how software works currently. And it's not realistic to expect volunteer maintainers to fix builds for ~70k builds across 2 architectures and 2 platforms.
