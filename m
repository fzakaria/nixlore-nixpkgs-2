From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Tue, 23 Feb 2021 07:45:16 +0000
Message-ID: <112928.c783980497@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-783980497
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am of the opinion we should make all gcc provided reproducible, just like every other package in Nixpkgs. If users want more performance, they can recompile gcc with profiling enabled, with `march=native`, and whatever other optimizations they would like to enable.

I don't like the idea that I need to recompile my compiler. Can we give people a better UX than this? How about making gcc_latest the fastest compiler with all optimization on?
