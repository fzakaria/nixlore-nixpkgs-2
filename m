From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2: fix build with Darwin sandbox enabled
Date: Fri, 26 May 2023 12:57:03 +0000
Message-ID: <234132.c1564354760@nixpkgs.nixlore.dev>
In-Reply-To: <234132@nixpkgs.nixlore.dev>
References: <234132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234132#issuecomment-1564354760
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234132` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- haskellPackages.http2
- haskellPackages.http2.doc (haskellPackages.http2.doc.doc)

`nix run nixpkgs#nixpkgs-review -- pr 234132 --build-args '--relaxed-sandbox' --package haskellPackages.http2`
