From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Tue, 15 Nov 2022 10:29:50 +0000
Message-ID: <199851.c1315109752@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1315109752
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The core of this implementation is the automatic deduplication of lisp dependencies when two separate systems are supplied by the same source derivation.

Does this mean that pre-compilation work is never shared between different «top-level» Common Lisp «targets» (like sets of packages for a shell or something)?
