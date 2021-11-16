From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] docopts: 0.6.3 -> 0.6.4
Date: Tue, 16 Nov 2021 11:55:11 +0000
Message-ID: <144499.c970198400@nixpkgs.nixlore.dev>
In-Reply-To: <144499@nixpkgs.nixlore.dev>
References: <144499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144499#issuecomment-970198400
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in [GitHub docs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners#about-code-owners):

> Code owners are automatically requested for review when someone opens a pull request that modifies code that they own. Code owners are not automatically requested to review draft pull requests.

The `release-*` branch may contain commits that are not in `master`, though I haven't opened a PR that targeted a wrong branch myself, I guess it will be a good idea to draft and maybe close the PR before changing the target branch and also I think you will need to do some rebases and force pushes to avoid merge conflict.
