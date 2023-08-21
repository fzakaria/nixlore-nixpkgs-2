From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: patch to support perl 5.38
Date: Mon, 21 Aug 2023 06:30:17 +0000
Message-ID: <249166.c1685728684@nixpkgs.nixlore.dev>
In-Reply-To: <249166@nixpkgs.nixlore.dev>
References: <249166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249166#issuecomment-1685728684
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying this fixed the rendering of standard unicode characters in urxvt for me, but glyphs added by nerdfonts patching are still broken, oddly. Anyone else seeing this behaviour?
