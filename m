From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 05 Oct 2023 12:21:29 +0000
Message-ID: <258614.c1748786294@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1748786294
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you test the following scenarios (or find someone to help you test them):

- [ ] aarch64-darwin
- [ ] x86_64-darwin
- [ ] Cross to aarch64-linux
- [ ] Cross to armv7l
- [ ] Static LLVM binary (I don't remember if we support it)
- [ ] Bumping packages that compiles with llvm16 to llvm17 (e.g. try Rust for starters)
