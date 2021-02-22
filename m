From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 22 Feb 2021 12:35:55 +0000
Message-ID: <112928.c783343283@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-783343283
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am of the opinion we should make all gcc provided reproducible, just like every other package in Nixpkgs. If users want more performance, they can recompile gcc with profiling enabled, with `march=native`, and whatever other optimizations they would like to enable.
