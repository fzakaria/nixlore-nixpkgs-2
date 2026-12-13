From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: don't depend on pproxy
Date: Sun, 13 Dec 2026 22:51:50 +0000
Message-ID: <602064.c7682030034@nixpkgs.nixlore.dev>
In-Reply-To: <602064@nixpkgs.nixlore.dev>
References: <602064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602064#issuecomment-7682030034
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213225150.Tyx0uESn9vciNnM85JrkQWQ8qFM5jHPwpD4b6wME3p0@z>

> Why not?

pproxy hasn't seen activity since 2024 and its dependency asyncssh is broken (fixed by #602112) on staging-next
