From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slackcat: init at 1.6
Date: Fri, 04 Sep 2020 23:55:28 +0000
Message-ID: <96222.c687478863@nixpkgs.nixlore.dev>
In-Reply-To: <96222@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222#issuecomment-687478863
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dali99 Thanks for your review. Do I need to add myself as a maintainer or the package developer themself?

You add yourself

For more information you can read
https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md and the linked guides in it :smiley: 

In your case you should have two commits
One adding you to the maintainers list
```
maintainers: add nasadorian
```
With the relevant information to `maintainers/maintainer-list.nix `

The other commit should be
```
slackcat: init at 1.6
```
adding the package itself.

There should be no more commits (so you need to force push your branch)
