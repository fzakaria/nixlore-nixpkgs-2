From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gql: add Security framework dependency on darwin
Date: Sat, 05 Aug 2023 22:19:42 +0000
Message-ID: <247398.c1666624298@nixpkgs.nixlore.dev>
In-Reply-To: <247398@nixpkgs.nixlore.dev>
References: <247398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247398#issuecomment-1666624298
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libgit2-sys` crate has opted to only work with one minor release of libgit2
https://github.com/rust-lang/git2-rs/blob/f35a3bbe1f4d60f4c2ed9fc3db7f490dbcde498d/libgit2-sys/build.rs#L17
