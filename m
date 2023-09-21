From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 21 Sep 2023 10:59:45 +0000
Message-ID: <256407.r1637447698@nixpkgs.nixlore.dev>
In-Reply-To: <256407@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#pullrequestreview-1637447698
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like a sensible solution to me. I like that you use a mechanism (the priorities) that is already widely available. Having to pass through `jq` feels like a bit of a hack but I cannot think of a better way. (The fact that `rust-motd` relies on ordering in a TOML file feels already pretty hackish to me.) The Nix implementation looks sound and the change is surprisingly tiny. Thanks for this!
