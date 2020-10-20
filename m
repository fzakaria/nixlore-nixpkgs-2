From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Tue, 20 Oct 2020 19:26:46 +0000
Message-ID: <100833.c713087553@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-713087553
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As [discussed on IRC](https://logs.nix.samueldr.com/nixos-dev/2020-10-17#1602944782-1602947523;), there are two orthogonal use cases: regular packages fetched from VCS (even temporarily), and projects that have both stable and unstable branch packaged

For the VCS use case: perhaps we should also consider whether `unstable` is the right marker at all? Often that version is not particularly 'unstable', just not assigned an explicit version number. Perhaps something else, like `-snapshot`, `-git`, `-vcs`, ... would make more sense?

For the 'projects that have both stable and unstable branch packaged' case: how does this relate to packages like etcd, where there's a `etcd` and a `etcd_3_4`? Should `etcd_3_4` also be the `pname`? What about packages that are known under multiple names (e.g. `jdk` also being `jdk14`)?
