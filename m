From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Document a workaround for using an FQDN as hostname
Date: Sat, 10 Oct 2020 17:48:48 +0000
Message-ID: <100151.r506114786@nixpkgs.nixlore.dev>
In-Reply-To: <100151@nixpkgs.nixlore.dev>
References: <100151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100151#pullrequestreview-506114786
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

manual builds fine
```
nix-build ./nixpkgs/nixos/release.nix -A manual.x86_64-linux
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
