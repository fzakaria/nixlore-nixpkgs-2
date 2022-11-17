From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] saber: init at 0.3.15
Date: Thu, 17 Nov 2022 02:45:57 +0000
Message-ID: <201075.c1317982524@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075#issuecomment-1317982524
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be possible to download the sources and build the app in one derivation, with a known final binary hash?

That is completely against the spirit of Nix, then we could just as well download a binary from upstream and package that. Also, it would be even harder to make deterministic.
