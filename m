From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: Update and use cmake to build mod_tile.so and renderd
Date: Thu, 16 Mar 2023 09:02:53 +0000
Message-ID: <221357.r1343200767@nixpkgs.nixlore.dev>
In-Reply-To: <221357@nixpkgs.nixlore.dev>
References: <221357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221357#pullrequestreview-1343200767
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice progress! 2 minor nits and it's ready to go:
- add `pkg-config` to `nativeBuildInputs`
- amend commit message subject to contain the attribute one can use to build the package: `apacheHttpdPackages.mod_tile` seems to work for me.
