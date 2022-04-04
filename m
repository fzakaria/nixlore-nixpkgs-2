From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Deduplicate bintools wrapper for multilib support
Date: Mon, 04 Apr 2022 06:08:48 +0000
Message-ID: <166947.c1087152972@nixpkgs.nixlore.dev>
In-Reply-To: <166947@nixpkgs.nixlore.dev>
References: <166947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166947#issuecomment-1087152972
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peperunas I took the thing from your other PR. I used to expose `glibc_multi` but then that got in the way. Kinda surprised it seems to work without it.
