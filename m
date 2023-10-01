From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Sun, 01 Oct 2023 17:28:59 +0000
Message-ID: <257458.c1742146487@nixpkgs.nixlore.dev>
In-Reply-To: <257458@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#issuecomment-1742146487
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This likely should've started as a warning; it's a rather broken and incomplete way to solve the problem, with no reasonable workarounds available to use while it's broken. Maybe it could assert that `cfg.config == {} || cfg.config == pkgs.config` to enable workarounds in some way?
