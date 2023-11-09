From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Thu, 09 Nov 2023 13:45:01 +0000
Message-ID: <169797.c1803859887@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#issuecomment-1803859887
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just learned, that [poetry2nix was dropped from Nixpkgs](https://github.com/NixOS/nixpkgs/pull/263308).
That would make it infeasible to add Weblate support to NixOS through this PR. I'd try to continue maintaining [the Flake](https://github.com/ngi-nix/weblate) instead.
