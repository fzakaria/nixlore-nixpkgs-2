From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nightly rustc needs `libz.so.1` to run
Date: Sat, 11 Jul 2020 20:13:31 +0000
Message-ID: <92946.c657122690@nixpkgs.nixlore.dev>
In-Reply-To: <92946@nixpkgs.nixlore.dev>
References: <92946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92946#issuecomment-657122690
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the dependency to libz is new and indeed intended. I suppose the rustup derivation needs to be updated accordingly.
