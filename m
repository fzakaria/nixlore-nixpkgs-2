From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Document a workaround for using an FQDN as hostname
Date: Sat, 10 Oct 2020 17:40:12 +0000
Message-ID: <100151.c706585832@nixpkgs.nixlore.dev>
In-Reply-To: <100151@nixpkgs.nixlore.dev>
References: <100151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100151#issuecomment-706585832
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the nixos manual, you need to specificy an architecture

```
nix-build nixos/release.nix -A manual.x86_64-linux
```
