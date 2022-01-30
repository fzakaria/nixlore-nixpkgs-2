From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `docbookrx` is impure, depends on nixpkgs checkout
Date: Sun, 30 Jan 2022 19:43:25 +0000
Message-ID: <152968.c1025216169@nixpkgs.nixlore.dev>
In-Reply-To: <152968@nixpkgs.nixlore.dev>
References: <152968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152968#issuecomment-1025216169
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem disappears after 7148ebef251c01b04675bdb2fe41edd8ec0ab9e5 `docbookrx: drop`. Not sure if it was a package problem or of some shared nix code.
