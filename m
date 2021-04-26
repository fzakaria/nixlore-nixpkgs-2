From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Mon, 26 Apr 2021 17:25:44 +0000
Message-ID: <118661.c827015488@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-827015488
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this year there's more freezing

For clarification for others, the freezing only applies to breaking changes (e.g. major version bumps) and PRs targeting staging for two weeks. Any non-breaking bump or PR targeting master will be unaffected.

However, there should be much less need to spam backport PRs, as ZHF will be on master for the first two weeks

EDIT: wording
