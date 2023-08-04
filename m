From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Fri, 04 Aug 2023 00:41:52 +0000
Message-ID: <176694.c1664813142@nixpkgs.nixlore.dev>
In-Reply-To: <176694@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#issuecomment-1664813142
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross-compiling `fd` fails with `error: failed to get bitcode from object file for LTO (Bitcode section not found in object file)`, presumably because of other assumptions that are compiled into the rustc binary
