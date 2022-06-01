From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on master: a 'i686-linux' with features {} is required to build ..., but I am a 'x86_64-linux'
Date: Wed, 01 Jun 2022 22:11:02 +0000
Message-ID: <168192.c1144192909@nixpkgs.nixlore.dev>
In-Reply-To: <168192@nixpkgs.nixlore.dev>
References: <168192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168192#issuecomment-1144192909
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the same bug as https://github.com/NixOS/nixpkgs/issues/86506#issuecomment-623746883

The commit that caused it in your config is https://github.com/mtoohey31/infra/commit/c43c7435e3772a65be302ea43c8e4c2cc370094a
