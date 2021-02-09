From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: 1.14.14 -> 1.14.15, go_1_15: 1.15.7 -> 1.15.8
Date: Tue, 09 Feb 2021 16:51:38 +0000
Message-ID: <112066.c776080985@nixpkgs.nixlore.dev>
In-Reply-To: <112066@nixpkgs.nixlore.dev>
References: <112066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112066#issuecomment-776080985
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, https://github.com/golang/go/issues/43570 fixed in go-1.15.8 looks pretty nasty. Basically random corruption on anything built with older compilers, and also happens on 64-bit platforms. So, I personally feel nixos 20.09 backport should target go 1.15.8, not 1.15.7; the Go team is pretty meticulous about stable being stable.
