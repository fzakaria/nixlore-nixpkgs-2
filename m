From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: disable flaky test
Date: Mon, 04 Oct 2021 06:30:19 +0000
Message-ID: <138236.c933182774@nixpkgs.nixlore.dev>
In-Reply-To: <138236@nixpkgs.nixlore.dev>
References: <138236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138236#issuecomment-933182774
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afraid not - it failed to build on my own machine due to insufficient memory, as I just wanted to evaluate *vector* I decided to move on for now instead.

That said, some more Googling reveals the root cause - it's an expired self-signed certificate in their test suite which expired on september 3rd: https://github.com/vectordotdev/vector/pull/9053.
