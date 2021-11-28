From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.keymap.qwertz fails on aarch64-linux
Date: Sun, 28 Nov 2021 20:47:15 +0000
Message-ID: <147294.c981149295@nixpkgs.nixlore.dev>
In-Reply-To: <147294@nixpkgs.nixlore.dev>
References: <147294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147294#issuecomment-981149295
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek the sleep patch does indeed fix the issue, at least when building on my Honeycomb. I do think it's odd though that the test fails in exactly the same way every time I run it. I'd expect it to fail less consistently, or in different ways…
