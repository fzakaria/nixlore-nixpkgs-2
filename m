From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 18:54:06 +0000
Message-ID: <100066.r506118264@nixpkgs.nixlore.dev>
In-Reply-To: <100066@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#pullrequestreview-506118264
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides these, here are general comments:

1. It'd be easier to review this if the indentation settings will be in a separate commit.
2. More comments to how the logic is going on inside `default.nix` regarding `srcs`.
3. Since there's no way to query a package's override options, it'd be nice to put a big comment at the start of `default.nix` with all the possible ways one can override `srcs`.
