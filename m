From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Tue, 31 May 2022 01:17:23 +0000
Message-ID: <174804.c1141575123@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1141575123
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The evaluation error in [#174629 (comment)](https://github.com/NixOS/nixpkgs/pull/174629#issuecomment-1138426280) was caused by a legitimate incompatibility where upstream had marked the package as incompatible with 3.10+.

It's not uncommon for poetry2nix to break eval: https://github.com/NixOS/nixpkgs/pull/139480#issuecomment-1108053393
I think that's a design flaw.
