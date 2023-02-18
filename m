From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix installPhase
Date: Sat, 18 Feb 2023 17:33:29 +0000
Message-ID: <216977.r1304618959@nixpkgs.nixlore.dev>
In-Reply-To: <216977@nixpkgs.nixlore.dev>
References: <216977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216977#pullrequestreview-1304618959
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First of all, thank you for contributing!

From a quick glance, I don't see anything wrong with your changes (tho I have neither tested them nor attempted to reproduce the original problem), however a couple of "meta" changes are required before this PR can be merged.

Please target the `master` branch instead of `nixos-unstable` (you should be able to edit the Pull Request and select master as the base). Further more, please format your commit message and PR name as outlined in the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md):

> Format the commit messages in the following way:
> ```
> (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
>
> (Motivation for change. Link to release notes. Additional information.)
> ```
In your case this could look something like this: `zap: fix installPhase`. Please note that not only the PR should be named like this, but also the commit itself. You can update it locally using `git commit --amend` and then `git push --force-with-lease`.
