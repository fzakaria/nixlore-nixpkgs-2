From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Tue, 28 Jul 2020 21:57:16 +0000
Message-ID: <93700.c665304339@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-665304339
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this is breaking the way this service is configured I think just mentioning it in the release notes is enough, given this change will not redefine the directory nor user out of the box without users intervention.

But you have a good point that it would be useful if the release notes did mention this change, just in case. @1000101 do you mind opening an addendum?
