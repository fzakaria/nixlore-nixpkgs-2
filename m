From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.8 -> 4.6.0
Date: Mon, 10 Apr 2023 02:49:21 +0000
Message-ID: <225326.c1501322780@nixpkgs.nixlore.dev>
In-Reply-To: <225326@nixpkgs.nixlore.dev>
References: <225326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225326#issuecomment-1501322780
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this works. But it currently has an extra patch to be able to use `buildRustPackage` and then call `make install-data` with `prefix=$out`.

This enables us to not replicate all of the data install commands in the derivation.

I'm going to wait and see if upstream accepts the patch.
