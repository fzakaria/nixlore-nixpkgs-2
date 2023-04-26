From: "samlich" <samlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.25.2 -> 1.26.0
Date: Wed, 26 Apr 2023 12:41:09 +0000
Message-ID: <228197.c1523354377@nixpkgs.nixlore.dev>
In-Reply-To: <228197@nixpkgs.nixlore.dev>
References: <228197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228197#issuecomment-1523354377
X-GitHub-Login: samlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version adds rust-analyzer as a proxy. I think if you add it to `binlinks` in `postInstall`, this will add support for that.
