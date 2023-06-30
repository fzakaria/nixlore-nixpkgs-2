From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Fri, 30 Jun 2023 14:48:52 +0000
Message-ID: <220204.c1614763835@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-1614763835
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but I'd really like there to be an upstream issue about this. They shouldn't be passing -m32 to the native compiler just because they're cross compiling for 32 bit.

I create an issue upstream but I am not expecting much https://github.com/nodejs/node/issues/48612. This is a common issue I saw with other bytecode compilers (for example luajit).
