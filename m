From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/build: skip packages without meta
Date: Wed, 09 Sep 2020 12:42:03 +0000
Message-ID: <97514.c689536976@nixpkgs.nixlore.dev>
In-Reply-To: <97514@nixpkgs.nixlore.dev>
References: <97514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97514#issuecomment-689536976
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz I would like to use `nix-build maintainers/scripts/build.nix --argstr maintainer username` on darwin. Is it possible to adjust this script to skip all packages not supported on current platform (darwin)?
