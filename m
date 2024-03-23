From: "AregevDev" <AregevDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clangUseLLVM cannot find libunwind.so
Date: Sat, 23 Mar 2024 10:26:49 +0000
Message-ID: <201591.c2016441265@nixpkgs.nixlore.dev>
In-Reply-To: <201591@nixpkgs.nixlore.dev>
References: <201591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201591#issuecomment-2016441265
X-GitHub-Login: AregevDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No matter what LLVM package version I use, there's no `-L` flag to libunwind's location. Manually adding it to the `/nix/store` location works ofc.
