From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `chromium-110.0.5481.177` is not supported on `x86_64-darwin`
Date: Thu, 09 Mar 2023 01:55:01 +0000
Message-ID: <220169.c1461149160@nixpkgs.nixlore.dev>
In-Reply-To: <220169@nixpkgs.nixlore.dev>
References: <220169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220169#issuecomment-1461149160
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it.
https://github.com/NixOS/nixpkgs/commit/f1e06fa1101d18071555410abd2af8e24c929433

It's a bug in the `vhs` package (or... it at least needs to not depend on chromium if the system is darwin)
