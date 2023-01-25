From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat10, gnat9, gnat6: drop the packages
Date: Wed, 25 Jan 2023 01:30:51 +0000
Message-ID: <210564.c1402923581@nixpkgs.nixlore.dev>
In-Reply-To: <210564@nixpkgs.nixlore.dev>
References: <210564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210564#issuecomment-1402923581
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat actually there is a need to have gnat6 to bootstrap coreboot 4.11 buildstack, otherwise kgpe-d16 stuck to coreboot 4.11 won't ever have reproducible builds.

What are the steps to revive gnat6?
@Mic92 @ofborg @vcunat ?!

https://github.com/osresearch/heads/pull/1269#issuecomment-1401060049
