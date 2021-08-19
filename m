From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 5.4 -> 5.13
Date: Thu, 19 Aug 2021 19:08:57 +0000
Message-ID: <134733.c902169857@nixpkgs.nixlore.dev>
In-Reply-To: <134733@nixpkgs.nixlore.dev>
References: <134733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134733#issuecomment-902169857
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the magic threshold for determining that it should go to staging? I routinely see PRs in the 500-1000 rebuilds bucket go directly to master (recent examples: [1](https://github.com/NixOS/nixpkgs/pull/131982) [2](https://github.com/NixOS/nixpkgs/pull/133567)).

Frankly, I don't have the time to test a nix-build of this PR on staging since 1. half of the time the branch is broken; 2. when it's not broken it wants me to rebuild stdenv and gcc locally.
