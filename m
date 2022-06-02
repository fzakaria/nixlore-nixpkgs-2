From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Thu, 02 Jun 2022 21:17:57 +0000
Message-ID: <158669.c1145350119@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1145350119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's feasible to have it on by default as it'll necessarily pull in 4 GHCs (RTS is linked dynamically).
