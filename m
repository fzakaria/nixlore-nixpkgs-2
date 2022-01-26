From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: require argc to be at least one
Date: Wed, 26 Jan 2022 13:43:51 +0000
Message-ID: <156822.c1022209915@nixpkgs.nixlore.dev>
In-Reply-To: <156822@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822#issuecomment-1022209915
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the program was using `assert` like this already, and there is `#undef NDEBUG` to make sure asserts get compiled. I think it's a weird use of `assert`, but I don't want to do heavy refactors of this code.

EDIT: Oh, I see what you mean. I will be checking `assert.h` header and probably do some refactors.
