From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmp, gmp5: add patch for CVE-2021-43618
Date: Fri, 10 Dec 2021 01:40:10 +0000
Message-ID: <149488.c990511560@nixpkgs.nixlore.dev>
In-Reply-To: <149488@nixpkgs.nixlore.dev>
References: <149488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149488#issuecomment-990511560
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the added `gmp5` patch: it needed a little alteration, but I'm satisfied with it because `BITS_TO_LIMBS` happens to expand to exactly the term used in `gmp5`, and the definition of `mp_bitcnt_t` is the same (`unsigned long int`) on both gmp 5 and 6.
