From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Thu, 28 Nov 2024 19:19:08 +0000
Message-ID: <205690.c2506672695@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-2506672695
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/357053 there will be two instances left where `$stdenv/setup` is sourced without structuredAttrs support. Leaving them as TODO here:
- [ ] https://github.com/NixOS/nixpkgs/blob/d225878f0f482617b5388450932ade6ec6927149/pkgs/development/web/nodejs/node-npm-build-npm-package-logic.patch#L53
- [ ] https://github.com/NixOS/nixpkgs/blob/d225878f0f482617b5388450932ade6ec6927149/pkgs/build-support/docker/default.nix#L1170-L1171
