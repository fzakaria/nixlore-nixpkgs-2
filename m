From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Thu, 05 Oct 2023 17:43:52 +0000
Message-ID: <257792.c1749376202@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1749376202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still thousands (!) of regressed builds:
https://hydra.nixos.org/eval/1800057?compare=1800043#tabs-now-fail

At a quick glance mostly leaf builds (unusual to have so many), often looking related to python-updates or go upgrade.
