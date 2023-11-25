From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miru: init at 4.5.10
Date: Sat, 25 Nov 2023 17:36:07 +0000
Message-ID: <172872.c1826383862@nixpkgs.nixlore.dev>
In-Reply-To: <172872@nixpkgs.nixlore.dev>
References: <172872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172872#issuecomment-1826383862
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a new convention for packages' paths: [by-name](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md).

In this case, `pkgs/applications/video/miru/default.nix` should be moved to `pkgs/by-name/mi/miru/package.nix`.
