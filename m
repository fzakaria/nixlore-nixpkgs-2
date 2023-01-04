From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Wed, 04 Jan 2023 17:35:51 +0000
Message-ID: <208951.c1371224577@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-1371224577
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What git rev did your nix shell pick up? This will end up different on anyone who tests this later than you, making reproducing more complicated.

With rev a2d2f70b82ada0eadbcb1df2bca32d841a3c1bf1 (where my `<nixpkgs>` points) I am unable to reproduce this.
