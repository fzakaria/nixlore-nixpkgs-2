From: "este-rs" <este-rs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mplus-outline-fonts: add github release
Date: Wed, 23 Mar 2022 18:35:31 +0000
Message-ID: <151705.c1076686561@nixpkgs.nixlore.dev>
In-Reply-To: <151705@nixpkgs.nixlore.dev>
References: <151705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151705#issuecomment-1076686561
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated upstream and rebased on top of fresh nixpkgs; also added `recurseIntoAttrs` at the top-level.

@SuperSandro2000 Thank you for your lints. And to answer your question: the GitHub release of M+ actually contains a different set of font styles – under different names, too – which would make it a breaking change if we replaced the OSDN release with it. Many users depend on the old M+ font set to be available on their system and we wouldn’t want to force their hand in replacing the configuration files for their editors and whatnot. This way we at least get a “deprecation period” (though I don’t think I have the freedom to declare the OSDN release as deprecated here. A warning could be nice though).
