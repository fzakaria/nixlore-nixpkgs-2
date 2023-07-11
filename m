From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix cryptoSupport by making libgcrypt-config available
Date: Tue, 11 Jul 2023 21:19:21 +0000
Message-ID: <242920.c1631526308@nixpkgs.nixlore.dev>
In-Reply-To: <242920@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920#issuecomment-1631526308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is caused by `strictDeps`. We should patch the configure script to use pkg-config instead, otherwise cross-compilation will probably not work. Ideally, we would propose this upstream.
