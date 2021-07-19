From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: 0.4.0 -> 0.4.1
Date: Mon, 19 Jul 2021 08:44:04 +0000
Message-ID: <130508.c882364472@nixpkgs.nixlore.dev>
In-Reply-To: <130508@nixpkgs.nixlore.dev>
References: <130508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130508#issuecomment-882364472
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot to comment when I pushed the commit.

> Why doesn't `nix-prefetch` appear in PATH on macOS?

As `platforms` was unset it was only being built as a dependency of `nix-update` on darwin so `nixpkgs-review` didn't include it.
