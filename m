From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Sat, 11 Jul 2020 12:52:30 +0000
Message-ID: <91422.c657058472@nixpkgs.nixlore.dev>
In-Reply-To: <91422@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#issuecomment-657058472
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 might have some more real-world examples of packages using this.

On the other hand, shouldn't we be able to configure this by mutationg `makeFlags` before building, and use that instead of the patch?
