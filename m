From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-plymouth: init at unstable-2022-12-10
Date: Fri, 19 May 2023 16:42:09 +0000
Message-ID: <232651.rc1199165962@nixpkgs.nixlore.dev>
In-Reply-To: <232651.rc1198563203@nixpkgs.nixlore.dev>
References: <232651@nixpkgs.nixlore.dev> <232651.rc1198563203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232651#discussion_r1199165962
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

To split a commit, you can use "git reset --soft" to undo the commit and commit again.

> Also, after I finish making changes, should I squash the commits so that there's only the "init at" commit and the one for adding myself as a maintainer?

Yes, it is preferable to squash into two commits with "git rebase" at the end.
