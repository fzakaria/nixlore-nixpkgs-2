From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: init at 0.10.1
Date: Mon, 15 Feb 2021 07:31:41 +0000
Message-ID: <112004.c779013826@nixpkgs.nixlore.dev>
In-Reply-To: <112004@nixpkgs.nixlore.dev>
References: <112004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112004#issuecomment-779013826
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you want to do? We can set darwin specific stuff like `++ lib.optionals stdenv.isDarwin [ clang ];`.

@SuperSandro2000 I want to set the `CXX` variable so that it would use the `g++` compiler. So something equivalent of this
```sh
CC=/usr/local/bin/gcc-10 CXX=/usr/local/bin/g++-10 cargo build -p tremor-cli
```
