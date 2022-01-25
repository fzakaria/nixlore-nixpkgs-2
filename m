From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk: use sparse checkouts for smaller downloads
Date: Tue, 25 Jan 2022 17:10:52 +0000
Message-ID: <156342.rc791941243@nixpkgs.nixlore.dev>
In-Reply-To: <156342.rc790330641@nixpkgs.nixlore.dev>
References: <156342@nixpkgs.nixlore.dev> <156342.rc790330641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156342#discussion_r791941243
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -96,6 +97,23 @@ let
>          maintainers = with maintainers; [ mathnerd314 emily ];
>        };
>      };

I cherry-picked the commit into this PR.

@NickCao Are you okay with https://github.com/NixOS/nixpkgs/pull/156342/commits/7e0ff044a40423b33bafbc8046a6e29692200698 being merged?

EDIT: It's now https://github.com/NixOS/nixpkgs/pull/156342/commits/f8832996d883756c4ae0a1487173e46438d53a04 since the PR has been rebased against a newer commit.
