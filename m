From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imlib2: support webp by default, use full package in image viewers
Date: Tue, 27 Sep 2022 22:35:46 +0000
Message-ID: <193096.c1260144411@nixpkgs.nixlore.dev>
In-Reply-To: <193096@nixpkgs.nixlore.dev>
References: <193096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193096#issuecomment-1260144411
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, passthru.tests pass & all updated image viewers build for me, nixos x86_64 & macos 10.15 (for those applicable to each platform).

But this will need to be re-targeted at staging because of the large number of rebuilds (using the technique described in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)
