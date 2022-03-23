From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: 7.0.2 -> 7.1.0
Date: Wed, 23 Mar 2022 18:43:12 +0000
Message-ID: <164526.c1076694374@nixpkgs.nixlore.dev>
In-Reply-To: <164526@nixpkgs.nixlore.dev>
References: <164526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164526#issuecomment-1076694374
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a common problem with almost all passthru'd `nixosTests`, and I've been advised to just go with it rather than trying to solve it with funny tricks.

FWIW I've found the most straightforward way of achieving it to be using `lib.fix`.
