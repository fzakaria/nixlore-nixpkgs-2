From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Tue, 04 Jul 2023 13:29:03 +0000
Message-ID: <241339.rc1252034066@nixpkgs.nixlore.dev>
In-Reply-To: <241339.rc1251291125@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.rc1251291125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1252034066
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

No, every distinct change should be in its own separate commit.
Think atomic commits.

But fixups and such, should be squashed.

Excerpt from https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches, which is linked to in https://github.com/NixOS/nixpkgs/blob/87ef73d4e3c7c4a64dc0f8a653f7d7886cc6b459/CONTRIBUTING.md

>  Make commits of logical units. 

And from [the manual's section regarding `maintainer-list.nix`](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers):

> There is no restriction to becoming a maintainer, just add yourself to that list in a separate commit titled "maintainers: add alice" in the same pull request, and reference maintainers with `maintainers = with lib.maintainers; [ alice bob ]`.
