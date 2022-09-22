From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rustc: build with jemalloc"
Date: Thu, 22 Sep 2022 04:11:37 +0000
Message-ID: <192328.c1254501091@nixpkgs.nixlore.dev>
In-Reply-To: <192328@nixpkgs.nixlore.dev>
References: <192328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192328#issuecomment-1254501091
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/winterqt/nixpkgs/commit/b34decf9adadd8a38337ba4271ac8f84416c04d0

I'd be a bit concerned about having `rustc` on 11.0 and `cargo`/`buildRustpackage` on 10.12, not sure if it might need other changes as well? https://github.com/NixOS/nixpkgs/pull/180931 is also working on moving rust to 11.0.
