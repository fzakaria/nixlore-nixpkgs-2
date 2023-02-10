From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add stdenv.isAarchDarwin
Date: Fri, 10 Feb 2023 15:13:35 +0000
Message-ID: <215685.c1425949531@nixpkgs.nixlore.dev>
In-Reply-To: <215685@nixpkgs.nixlore.dev>
References: <215685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215685#issuecomment-1425949531
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how I feel about CPU & OS at the same time shorthands, especially when we currently don't have any today. Is `(stdenv.isDarwin && stdenv.isAarch64)` onerous to write?

It also encourages differences between x86 and Aarch64 Darwin and that is not good --- supporting Darwin is enough work already ideally x86 vs aarch64 differ as little as possible.
