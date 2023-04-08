From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build for `openai-hs`
Date: Sat, 08 Apr 2023 10:09:07 +0000
Message-ID: <223590.c1500856524@nixpkgs.nixlore.dev>
In-Reply-To: <223590@nixpkgs.nixlore.dev>
References: <223590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223590#issuecomment-1500856524
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around that by disabling profiling (which is quite a headache though): https://gitlab.haskell.org/ghc/ghc/-/issues/21291
