From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Sat, 08 Jul 2023 21:05:04 +0000
Message-ID: <217428.c1627489120@nixpkgs.nixlore.dev>
In-Reply-To: <217428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#issuecomment-1627489120
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. I've cleaned up the code and updated the original implementation to:

- Use `-s SINGLE_FILE`, which allows `figlet` and `hello` to build working binaries.
- Use `wrapCC` and `wrapBintools` 
- Test with more packages such as `gmp` and `sqlite`
- Support Emscripten Ports
- Avoid darwin mass rebuild
- Include documentation
