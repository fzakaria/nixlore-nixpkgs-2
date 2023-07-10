From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Mon, 10 Jul 2023 02:12:19 +0000
Message-ID: <242091.c1627970373@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1627970373
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the PR tracker (https://nixpk.gs/pr-tracker.html?pr=242043), the PR behind f8043b5 is available in `nixos-unstable-small`

But when I try to use it using:
`NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/nixos-unstable-small#davinci-resolve`
(`nixos-unstable-small` is currently at 986caf51a859110e3adba09ac5e0240e192014cd)

I'm getting the same error, do I need something else to try it?
