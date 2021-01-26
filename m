From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R built with MKL computes incorrect results
Date: Tue, 26 Jan 2021 17:37:05 +0000
Message-ID: <104026.c767707086@nixpkgs.nixlore.dev>
In-Reply-To: <104026@nixpkgs.nixlore.dev>
References: <104026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104026#issuecomment-767707086
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current workaround I came up with is to disable the pluggable BLAS and add the proper link options recommended by Intel to R derivation. See https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-765754129.
