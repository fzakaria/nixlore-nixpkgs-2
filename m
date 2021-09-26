From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Texinfo failing to download on staging
Date: Sun, 26 Sep 2021 08:30:41 +0000
Message-ID: <139470.c927259283@nixpkgs.nixlore.dev>
In-Reply-To: <139470@nixpkgs.nixlore.dev>
References: <139470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139470#issuecomment-927259283
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would using `nixUnstable` instead of `nix` on hydra builder be an option until `nix` is fixed? (AFAIU `nixUnstable` already has the fix). Or too risky to get bugs creep in?
