From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.x86_64-darwin.hello fails with infinite recursion at stdenv/generic/make-derivation.nix
Date: Mon, 11 Apr 2022 04:42:29 +0000
Message-ID: <165804.c1094545259@nixpkgs.nixlore.dev>
In-Reply-To: <165804@nixpkgs.nixlore.dev>
References: <165804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165804#issuecomment-1094545259
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compiling to darwin requires the macOS SDK and can only be done from a darwin host. Closing for now.
