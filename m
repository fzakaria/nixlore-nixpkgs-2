From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-logout: init at 1.4
Date: Tue, 05 Sep 2023 17:52:56 +0000
Message-ID: <253437.c1707053257@nixpkgs.nixlore.dev>
In-Reply-To: <253437@nixpkgs.nixlore.dev>
References: <253437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253437#issuecomment-1707053257
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank why  homepage -> website? [Website is not a documented meta attribute](https://nixos.org/manual/nixpkgs/unstable/#sec-standard-meta-attributes).
Also, wouldn't it be easier to just wait until RFC 101 gets merged, and the whole codebase gets autoformatted before we try to enforce rules like spaces in lists.
To be clear, I'm also in favor of spaces in lists, but I can't be bothered to add them in manually after alejandra removes them.
When the RFC 101 autoformatter is ready, I will gladly switch to that one.
