From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `tor-browser-bundle-bin-10.0.17` package fails to install with message: "Assertion failed: size_ < capacity_ (src/libexpr/attr-set.hh: push_back: 54)".
Date: Thu, 17 Jun 2021 08:48:42 +0000
Message-ID: <126669.c863056071@nixpkgs.nixlore.dev>
In-Reply-To: <126669@nixpkgs.nixlore.dev>
References: <126669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126669#issuecomment-863056071
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #112465
This issue is fixed by NixOS/nix#4634 in Nix 2.3.11+ (you're currently running 2.3.9)
