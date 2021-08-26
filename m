From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] gnu-efi: 3.0.11 -> 3.0.13 bump broke systemd build
Date: Thu, 26 Aug 2021 08:36:22 +0000
Message-ID: <135758.c906209082@nixpkgs.nixlore.dev>
In-Reply-To: <135758@nixpkgs.nixlore.dev>
References: <135758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135758#issuecomment-906209082
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a current PR to update systemd https://github.com/NixOS/nixpkgs/pull/131618
Could you try to build the new version of systemd with that gnu-efi update ?
if it works with systemd 249 then we should probably revert the update until the PR is merged.

Thank you for reporting, it's great that this was found so fast.
In the future, if you tag this issue in the PR concerned, the original people making the PR, should be able to test/confirm and revert it.
