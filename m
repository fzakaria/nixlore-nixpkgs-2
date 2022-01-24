From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.64 -> 0.66
Date: Mon, 24 Jan 2022 02:39:07 +0000
Message-ID: <156351.r860432781@nixpkgs.nixlore.dev>
In-Reply-To: <156351@nixpkgs.nixlore.dev>
References: <156351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156351#pullrequestreview-860432781
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like one of the dependencies (libmd) is not supported on `x86_64-darwin`, so maybe this package should change `platforms` to exclude `x86_64-darwin`? Can be a follow-up PR.
```
error: Package ‘libmd-1.0.4’ in /Users/gordias/Documents/Code/nixpkgs/pkgs/development/libraries/libmd/default.nix:18 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
Otherwise, LGTM (but was unable to build/test on my machine)
