From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/config.nix: Add warnUndeclaredOptions
Date: Tue, 10 May 2022 04:59:25 +0000
Message-ID: <171014.c1121933154@nixpkgs.nixlore.dev>
In-Reply-To: <171014@nixpkgs.nixlore.dev>
References: <171014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171014#issuecomment-1121933154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a very good point @zhaofengli. I've updated the PR.

First I figured I'd use `foldAttrs` for strictness, but that does the wrong thing. Without `lib` functions to make it simple, I decided to use the existing `config.warnings` instead.
