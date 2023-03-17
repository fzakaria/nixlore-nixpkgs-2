From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: 1.3.1 -> 1.3.3
Date: Fri, 17 Mar 2023 17:03:31 +0000
Message-ID: <221688.c1474138300@nixpkgs.nixlore.dev>
In-Reply-To: <221688@nixpkgs.nixlore.dev>
References: <221688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221688#issuecomment-1474138300
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cachix segfaults, but we're unable to come down to the core of the issue since the coredump has corrupted stack.

We're now testing if GHC 9.4 works.
