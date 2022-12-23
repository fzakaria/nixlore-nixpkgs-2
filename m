From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.65.0 -> 1.66.0
Date: Fri, 23 Dec 2022 18:42:24 +0000
Message-ID: <206270.c1364178480@nixpkgs.nixlore.dev>
In-Reply-To: <206270@nixpkgs.nixlore.dev>
References: <206270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206270#issuecomment-1364178480
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm: does my approach to the libiconv situation make sense to you both, are there any issues? This should cause no breakages right now, but it just makes things easier for us to eventually start only adding it when needed by not propagating it alongside `rustc` (only adding it to the inputs of any Rust package using `buildRustPackage`, as we did previously).
