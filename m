From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue for `llvmPackages_15` changes
Date: Mon, 30 Jan 2023 02:58:34 +0000
Message-ID: <213033.c1407917622@nixpkgs.nixlore.dev>
In-Reply-To: <213033@nixpkgs.nixlore.dev>
References: <213033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213033#issuecomment-1407917622
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the other PR this technique was used for newer requirements https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1402777803 it use gcc on linux and not clang which might not be the default. This patch avoid mixing compiler, What do you think ?

I think I will try to enable test for libcxx on x86_64-darwin. I thought on enabling the test on all platforms and disabling those failing like https://github.com/NixOS/nixpkgs/blob/84eed3e542e7094d291da8fb50a9be13e4230f0f/pkgs/development/compilers/llvm/15/llvm/default.nix#L239-L243

So other works doesn't add regression and we can still keep progress.
