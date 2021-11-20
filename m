From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: Make msize larger to silence warning
Date: Sat, 20 Nov 2021 12:29:17 +0000
Message-ID: <142577.c974643080@nixpkgs.nixlore.dev>
In-Reply-To: <142577@nixpkgs.nixlore.dev>
References: <142577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142577#issuecomment-974643080
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nixosTests.hibernate` and blocks `nixos-unstable` channel; example on Hydra: https://hydra.nixos.org/build/158899310

Any ideas?  It seems very well reproducible, Hydra retried and I locally bisected it to ecf388e90 with retries.
