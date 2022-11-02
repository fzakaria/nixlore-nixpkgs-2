From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: add dhtBootstrapNodes option
Date: Wed, 02 Nov 2022 14:46:31 +0000
Message-ID: <199016.c1300572524@nixpkgs.nixlore.dev>
In-Reply-To: <199016@nixpkgs.nixlore.dev>
References: <199016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199016#issuecomment-1300572524
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU [tr-dht.cc](https://github.com/transmission/transmission/blob/611d36ac84f24adf4b4237b49a411cba3276ca60/libtransmission/tr-dht.cc#L404-L431), creating an empty `dht.bootstrap` file (the default), does not disable the bootstrapping from `dht.transmissionbt.com`. So that's good.
