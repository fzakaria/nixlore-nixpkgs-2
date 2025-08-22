From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Fri, 22 Aug 2025 17:40:06 +0000
Message-ID: <208951.c3215127322@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3215127322
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now running into this issue as well after updating my dotfiles flake to the latest nixpkgs versions. Same behavior as the others. An additional problem is that I updated my system yesterday as well which I assume might be part of the issue and why this is popping up again.

Rolling back to HM gen from Aug 8th fixed things for now.
