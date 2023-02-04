From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: set groff mdoc os registers properly
Date: Sat, 04 Feb 2023 05:08:02 +0000
Message-ID: <214307.c1416664001@nixpkgs.nixlore.dev>
In-Reply-To: <214307@nixpkgs.nixlore.dev>
References: <214307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214307#issuecomment-1416664001
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we thought that mandoc inspects `/etc/os-release` or something like that, but it looks like the os it uses is just built into the package too: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/mandoc/default.nix#L27

not sure what to do with that knowledge to be honest. groff was explicitly set to `Nixpkgs` because nixos is just one user of nixpkgs, mandoc went the other way.
