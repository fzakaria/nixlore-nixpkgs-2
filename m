From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Tue, 21 Nov 2023 09:59:27 +0000
Message-ID: <255192.c1820587664@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1820587664
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke `python3.pkgs.deltachat`: [#267870 (comment)](https://github.com/NixOS/nixpkgs/pull/267870#issuecomment-1819032158)

Good find! Proposed the fix as https://github.com/NixOS/nixpkgs/pull/268920
