From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `allowUnfreePredicate` is not respected with the `burpsuite` package
Date: Tue, 04 Jul 2023 04:25:05 +0000
Message-ID: <238466.c1619457579@nixpkgs.nixlore.dev>
In-Reply-To: <238466@nixpkgs.nixlore.dev>
References: <238466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238466#issuecomment-1619457579
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you set `allowUnfreePredicate` in another module? Multiple predicates do not merge as you might expect. See https://github.com/NixOS/nixpkgs/issues/197325.
