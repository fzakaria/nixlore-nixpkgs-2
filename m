From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixosTests.keymap.qwertz: reduce platforms in `tested`"
Date: Sun, 05 Dec 2021 09:57:57 +0000
Message-ID: <148546.r823370947@nixpkgs.nixlore.dev>
In-Reply-To: <148546@nixpkgs.nixlore.dev>
References: <148546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148546#pullrequestreview-823370947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The fix didn't resolve the problem on Hydra, apparently: https://hydra.nixos.org/build/160825190
(I believe that is on commit after merging it.)
