From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: move the systems variable into lib.systems
Date: Tue, 20 Apr 2021 01:05:23 +0000
Message-ID: <119913.c822894518@nixpkgs.nixlore.dev>
In-Reply-To: <119913@nixpkgs.nixlore.dev>
References: <119913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119913#issuecomment-822894518
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why we need this arbitrary list at all. But I suppose I don't understand many things about flakes.

Check out `pkgs/top-level/release-lib.nix` which is probably a better place to coordinate how this stuff should work.
