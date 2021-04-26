From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Mon, 26 Apr 2021 19:30:16 +0000
Message-ID: <120761.c827089460@nixpkgs.nixlore.dev>
In-Reply-To: <120761@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#issuecomment-827089460
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @legendofmiracles!

I can reproduce that crash with `nix-shell --pure` (which i'm surprised nix-review doesn't use) and I force pushed the addition of an iconTheme input which fixes the crash.
