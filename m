From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Thu, 18 Aug 2022 21:27:53 +0000
Message-ID: <187068.c1219982610@nixpkgs.nixlore.dev>
In-Reply-To: <187068@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#issuecomment-1219982610
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh. I tried to disable warnings with `-gnatwA`, but it doesn't help. Weird. Patching the code seems not really feasible, because it's complaining at just too many places.
