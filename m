From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/stdenv/meta.chapter.md: explain difference between broken and badPlatforms
Date: Mon, 24 Apr 2023 06:27:39 +0000
Message-ID: <225272.c1519459096@nixpkgs.nixlore.dev>
In-Reply-To: <225272@nixpkgs.nixlore.dev>
References: <225272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225272#issuecomment-1519459096
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  a more helpful comment would have been "please remember to squash before merging".

It is easier for everyone if the PR is rebased and kept in a mergable state as people forget to squash.

Also sometimes squash should be avoided anyway:

> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#writing-good-commit-messages
> Pull requests should not be squash merged in order to keep complete commit messages and GPG signatures intact and must not be when the change doesn't make sense as a single commit. This means that, when addressing review comments in order to keep the pull request in an always mergeable status, you will sometimes need to rewrite your branch's history and then force-push it with git push --force-with-lease.
