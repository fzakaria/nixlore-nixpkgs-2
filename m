From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Fri, 25 Dec 2020 20:34:10 +0000
Message-ID: <107594.c751288730@nixpkgs.nixlore.dev>
In-Reply-To: <107594@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#issuecomment-751288730
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine this is a big change for Darwin? And you might want to bump the `llvmPackages_7` in the darwin stdenv to `llvmPackages_8` too. (Unfortunately it must keep the hard-coded number.)

CC @NixOS/darwin-maintainers
