From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Fri, 11 Jun 2021 02:37:13 +0000
Message-ID: <125655.c859219062@nixpkgs.nixlore.dev>
In-Reply-To: <125655@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#issuecomment-859219062
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've disabled the test for now. I've opened an issue in nghttp2-rs asking how to pass a http2 at compilation
https://github.com/alexcrichton/nghttp2-rs/issues/2

Since disabling tests could be controversial, I'm going to leave this open for a bit.

I tested building on local and it worked, but I see there are some CI failures, will investigate.
