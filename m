From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubicsdr: fix for liquid-dsp v1.50
Date: Wed, 08 Nov 2023 23:12:18 +0000
Message-ID: <254649.c1802869556@nixpkgs.nixlore.dev>
In-Reply-To: <254649@nixpkgs.nixlore.dev>
References: <254649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254649#issuecomment-1802869556
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to repro in the current version, and confirm that this patch fixes the zooming bug.

Result of `nixpkgs-review pr 254649` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cubicsdr
