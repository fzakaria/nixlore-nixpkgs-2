From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.keymap.qwertz fails on aarch64-linux
Date: Fri, 03 Dec 2021 09:15:43 +0000
Message-ID: <147294.c985349345@nixpkgs.nixlore.dev>
In-Reply-To: <147294@nixpkgs.nixlore.dev>
References: <147294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147294#issuecomment-985349345
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it's far from elegant, I'd be fine with adding the sleep patch. Since it's only 10ms per character, I don't think the performance impact will be significant, and I'd prefer to start verifying the functionality again (major use case: encryption passphrase input, where the results aren't even visible).
