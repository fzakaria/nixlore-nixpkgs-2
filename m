From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: 0.0.97 -> 0.1.3
Date: Tue, 14 Jul 2020 20:35:20 +0000
Message-ID: <93140.c658399542@nixpkgs.nixlore.dev>
In-Reply-To: <93140@nixpkgs.nixlore.dev>
References: <93140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93140#issuecomment-658399542
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to mention that babashka releases include a static binary, originally created to work on Alpine, that seems to work on NixOS. I added it as an overlay to my nix config, and I have been using it for some weeks. I'd prefer to use the version from this PR, but in case it takes time to get merged, maybe someone else find it useful:  

https://github.com/jlesquembre/dotfiles/blob/38f5915e91d842516f1b1024a9b6970d89d7ffa6/overlays/common/default.nix#L45-L61
