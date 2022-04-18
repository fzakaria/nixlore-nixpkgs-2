From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: 2.6.7 -> 3.1.0
Date: Mon, 18 Apr 2022 08:27:13 +0000
Message-ID: <168929.c1101213794@nixpkgs.nixlore.dev>
In-Reply-To: <168929@nixpkgs.nixlore.dev>
References: <168929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168929#issuecomment-1101213794
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, too bad that we keep on merging stuff that hasn't been tested on both platforms. I stayed away from just bumping sumneko to the latest version as he introduced deprecations: https://github.com/sumneko/lua-language-server/issues/980

Hence my less ambitious PR: https://github.com/NixOS/nixpkgs/pull/168058

Ping me next time if you are looking for someone to test under x86_64-darwin @sei40kr
