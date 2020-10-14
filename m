From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-resurrect: init at 1.4.3
Date: Wed, 14 Oct 2020 13:11:39 +0000
Message-ID: <97480.c708392253@nixpkgs.nixlore.dev>
In-Reply-To: <97480@nixpkgs.nixlore.dev>
References: <97480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97480#issuecomment-708392253
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vldn-dev I found at least 2 issues:
- You need to add yourself to `nixpkgs/maintainers/maintainer-list.nix`.
- You need to add the following line to `nixpkgs/pkgs/top-level/all-packages.nix`
  `i3-resurrect = python3Packages.callPackage ../applications/window-managers/i3/i3-resurrect.nix { };
`
I suggest to add it after `i3-layout-manager = callPackage ../applications/window-managers/i3/layout-manager.nix { };
`

The reason I said "at least" is because the program is only partially working for me, but that might be either pebcac or an upstream issue.
