From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite2: pull in libgcc if not using gcc for compilation
Date: Mon, 13 Sep 2021 10:00:30 +0000
Message-ID: <123420.c918031324@nixpkgs.nixlore.dev>
In-Reply-To: <123420@nixpkgs.nixlore.dev>
References: <123420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123420#issuecomment-918031324
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a huge aarch64-darwin regression (~8k): https://hydra.nixos.org/eval/1704118?compare=nixpkgs-unstable-aarch64-darwin

libgcc build says
> *** Configuration aarch64-apple-darwin not supported
