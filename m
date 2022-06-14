From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Tue, 14 Jun 2022 17:01:41 +0000
Message-ID: <175358.c1155461598@nixpkgs.nixlore.dev>
In-Reply-To: <175358@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#issuecomment-1155461598
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen The only way I can get clang to have a `std::max_align_t` of `8` is when it's compiling for a 32 bit target. It makes sense as I think the target emscripten is using for web assembly is a 32 bit target (wasm32-unknown-unknown). Maybe the target argument is not sent correctly to the compiler?
