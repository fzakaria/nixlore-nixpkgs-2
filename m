From: "supersven" <supersven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIPS cross GCC fails to build
Date: Fri, 20 Nov 2020 09:57:03 +0000
Message-ID: <103959.c731068795@nixpkgs.nixlore.dev>
In-Reply-To: <103959@nixpkgs.nixlore.dev>
References: <103959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103959#issuecomment-731068795
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What definitely helps is rolling back some changes of https://github.com/NixOS/nixpkgs/commit/8f729c0070ec3f78edadeaebcbd110257fe4577e for MIPS and thus using GCC *8* for MIPS targets.

https://github.com/supersven/nixpkgs/tree/gcc8_for_mips -> https://github.com/supersven/nixpkgs/commit/6d2c51fa48ff282a07e62c02959099cf2193ebad
