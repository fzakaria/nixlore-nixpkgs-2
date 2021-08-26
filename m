From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] gnu-efi: 3.0.11 -> 3.0.13 bump broke systemd build
Date: Thu, 26 Aug 2021 09:24:48 +0000
Message-ID: <135758.c906242807@nixpkgs.nixlore.dev>
In-Reply-To: <135758@nixpkgs.nixlore.dev>
References: <135758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135758#issuecomment-906242807
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a current PR to update systemd #131618
> Could you try to build the new version of systemd with that gnu-efi update ?
> if it works with systemd 249 then we should probably revert the update until the PR is merged.

Looks like `systemd-249` does work as is against `gnu-efi-3.0.13`. Tested by applying both PRs against master.

> In the future, if you tag this issue in the PR concerned, the original people making the PR, should be able to test/confirm and revert it.

Aha, thank you!
