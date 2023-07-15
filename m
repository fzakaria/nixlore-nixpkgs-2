From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Sat, 15 Jul 2023 10:33:19 +0000
Message-ID: <242091.c1636731591@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1636731591
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be able to build off of: `NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:jshcmpbll/nixpkgs/jc/davinci_registration_payload#davinci-resolve`

Thanks, I confirm that works, I can build davinci-resolve (now I just need to find a suitable GPU.... 😅)
