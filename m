From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 28 Jun 2023 00:34:05 +0000
Message-ID: <188086.c1610406774@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1610406774
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaeladler Friendly poke about any movement on your solution?

---

Related to the chromium patch, it looks clear to me it would seldom need to change:
- theory: the contents are quite minimal and use low level APIs that seem unlikely to break
- practice: it's never needed to be updated in Guix since it was added >2.5 years ago ([git log](https://git.savannah.gnu.org/cgit/guix.git/log/gnu/packages/patches/ungoogled-chromium-extension-search-path.patch))

What about merging it and just dropping it at the first sign of trouble? I recon it'd have a good run as is.
