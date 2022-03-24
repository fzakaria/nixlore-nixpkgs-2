From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.44.0 -> 0.60.0
Date: Thu, 24 Mar 2022 10:02:47 +0000
Message-ID: <165473.c1077449560@nixpkgs.nixlore.dev>
In-Reply-To: <165473@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473#issuecomment-1077449560
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems cargo's `strip` option was stabilized in Rust 1.59: https://blog.rust-lang.org/2022/02/24/Rust-1.59.0.html#creating-stripped-binaries

The log @markus1189 posted shows that cargo 1.58 is (still) being used, so it makes sense that it fails.
