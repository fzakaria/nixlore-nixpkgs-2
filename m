From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.7.9 -> 1.18.4
Date: Tue, 13 Jun 2023 21:36:04 +0000
Message-ID: <237626.r1478069371@nixpkgs.nixlore.dev>
In-Reply-To: <237626@nixpkgs.nixlore.dev>
References: <237626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237626#pullrequestreview-1478069371
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead of creating a new package we should just update the existing one.
Newer versions of etcher apparently don't distribute i686-linux builds anymore, but this change is fine for nixos-unstable.

Also, please take a look at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), especially regarding commit messages. You can also take a look at previous commit messages in nixpkgs for reference.

If you change this PR to update the existing package this isn't relevant anymore but in case of new packages you also need to add them to [`pkgs/top-level/all-packages`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix).
