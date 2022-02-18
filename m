From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: onionshare-2.4: 9 advisories [7.5]
Date: Fri, 18 Feb 2022 15:53:26 +0000
Message-ID: <160688.c1044739590@nixpkgs.nixlore.dev>
In-Reply-To: <160688@nixpkgs.nixlore.dev>
References: <160688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160688#issuecomment-1044739590
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that all of these vulnerabilities are patched in Onionshare 2.5, which is the version available in both nixos-21.11 and nixos-unstable.

```
$ nix eval nixpkgs/nixos-21.11#onionshare.version
"2.5"
$ nix eval nixpkgs/nixos-unstable#onionshare.version
"2.5"
