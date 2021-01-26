From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/adapters.nix: add isStatic when static stdenv adapter is used
Date: Tue, 26 Jan 2021 02:41:33 +0000
Message-ID: <97047.c767250110@nixpkgs.nixlore.dev>
In-Reply-To: <97047@nixpkgs.nixlore.dev>
References: <97047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97047#issuecomment-767250110
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer What if we made `useLLVM` true on Darwin -- not by changing the way Darwin is bootstrapped, but making `useLLVM` confirm with it in the Darwin case. Since `useLLVM` already makes cross use LLVM and not GCC, I think this static darwin barely-cross would just work?
