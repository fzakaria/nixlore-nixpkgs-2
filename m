From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building polars fails with cmake dependency error
Date: Sun, 08 Jan 2023 20:10:51 +0000
Message-ID: <186245.c1374917580@nixpkgs.nixlore.dev>
In-Reply-To: <186245@nixpkgs.nixlore.dev>
References: <186245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186245#issuecomment-1374917580
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rustc_bootstrap = 1 is basically the equivalent of using nightly. Thats not ideal, but if we can get the package for now, then there js a chance we can get rid of it later. I would just add a comment above it to revisit the decision to keep this on every new rust version. The nightly api they are using will surely stabilize at some point. Are you interested in doing a PR ?
