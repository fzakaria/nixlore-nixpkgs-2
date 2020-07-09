From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 09 Jul 2020 22:53:36 +0000
Message-ID: <91121.c656389279@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-656389279
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything is working now. Hash-based cert folders works really nicely for triggering cert refreshes when configuration is changed. Before I take the PR out of WIP I want to write the new tests.

I would also like to know if anyone with more experience can tidy up the submodule (security.acme.certs.<cert>) changed + removed option assertions. I couldn't find a way to make use of functions in lib.modules so I had to partially reimplement them and I'm personally not happy with it.
