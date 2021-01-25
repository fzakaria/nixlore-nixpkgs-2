From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove go_bootstrap from all-packages.nix
Date: Mon, 25 Jan 2021 23:16:26 +0000
Message-ID: <110794.c767174273@nixpkgs.nixlore.dev>
In-Reply-To: <110794@nixpkgs.nixlore.dev>
References: <110794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110794#issuecomment-767174273
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about dropping the source bootstrap (which are x86_64 only, aarch64-linux is a binary) and switching to using binary only, similar to what we do for `rust`.

I expect that we'll need to make some changes here soon anyway to add support for `aarch64-darwin`.
