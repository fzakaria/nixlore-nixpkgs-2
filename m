From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.jax` build failure on x86_64-linux as of `7554374d`
Date: Wed, 03 Aug 2022 23:52:37 +0000
Message-ID: <183173.c1204592114@nixpkgs.nixlore.dev>
In-Reply-To: <183173@nixpkgs.nixlore.dev>
References: <183173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183173#issuecomment-1204592114
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mcwitt I'm working on a temporary fix to jax atm that just disables the failing tests (created upstream issue https://github.com/google/jax/issues/11722). Then I say we merge the etils PR, and then attempt a jax/jaxlib upgrade and try un-disabling the tests.
