From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.66.1 -> 1.67.0
Date: Fri, 27 Jan 2023 05:24:35 +0000
Message-ID: <212811.c1406037303@nixpkgs.nixlore.dev>
In-Reply-To: <212811@nixpkgs.nixlore.dev>
References: <212811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212811#issuecomment-1406037303
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some searching lead me to https://github.com/rust-lang/rust/issues/100474
this might require llvm 15, I can't reproduce this error with binarily distributed rust 1.67.0 with fenix that has llvm 15

not sure if there is a good way to fix this other than waiting for #191132, I have not seen a `dump_syms` issue which suggests that this update could break other packages as well
