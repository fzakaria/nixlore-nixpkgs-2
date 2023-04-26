From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Wed, 26 Apr 2023 05:21:06 +0000
Message-ID: <227914.c1522802021@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#issuecomment-1522802021
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made an attempt at refactoring the meta attribute checking/augmentation so it can be reused outside  `mkDerivation` with 21aaabcc10dfde864fcaa79d5d7c47e3bfd6efb3. ~~I feel the change should be /ok/~~ but would love to hear if anyone has better ideas for implementing it.

EDIT: scratch that ofborg eval fails :(
