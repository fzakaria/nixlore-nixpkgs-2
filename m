From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 01 Sep 2023 21:12:25 +0000
Message-ID: <249464.r1607592178@nixpkgs.nixlore.dev>
In-Reply-To: <249464@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#pullrequestreview-1607592178
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the changes in `applications/science/electronics/kicad` look ok to me
i'm unfamiliar with KiKit and don't know how to use these changes
but it builds and is a fairly clean addition to the KiCad wrapper package (`default.nix`)

the closest thing to a blocking issue would be calling the third party packages `kicadPackages`
(it seems like one could expect the KiCad project's `packages3d` there)
