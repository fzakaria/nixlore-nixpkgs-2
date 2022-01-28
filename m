From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: improve samples
Date: Fri, 28 Jan 2022 23:16:12 +0000
Message-ID: <153237.c1024734312@nixpkgs.nixlore.dev>
In-Reply-To: <153237@nixpkgs.nixlore.dev>
References: <153237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153237#issuecomment-1024734312
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch I'm trying to test it right now.

~~Can the hardware-based tests work with out-of-tree drivers? That is, instead of using `/dev/sgx_*` it would use `/dev/isgx`.~~

Nevermind, the above, it works with `/dev/isgx` (OOT driver) as well.

Hardware tests pass on my end.

Looks all good to me! Thanks @veehaitch!
