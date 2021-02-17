From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: init at 0.10.1
Date: Wed, 17 Feb 2021 02:50:10 +0000
Message-ID: <112004.c780260435@nixpkgs.nixlore.dev>
In-Reply-To: <112004@nixpkgs.nixlore.dev>
References: <112004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112004#issuecomment-780260435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What do you want to do? We can set darwin specific stuff like `++ lib.optionals stdenv.isDarwin [ clang ];`.
> 
> @SuperSandro2000 I want to set the `CXX` variable so that it would use the `g++` compiler. So something equivalent of this
> 
> ```shell
> CC=/usr/local/bin/gcc-10 CXX=/usr/local/bin/g++-10 cargo build -p tremor-cli
> ```

It really can't use the cc and c++ compiler? Our build infrastructure currently does not allow overwriting those variables easily.
