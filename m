From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpt2tc wrong cpu flags
Date: Sun, 11 Jun 2023 18:17:27 +0000
Message-ID: <237166.c1586272997@nixpkgs.nixlore.dev>
In-Reply-To: <237166@nixpkgs.nixlore.dev>
References: <237166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237166#issuecomment-1586272997
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpt2tc package currently uses compiled binaries from Fabrice Bellard; I could rewrite the package to compile from the open-source release of its code, but it still relies on a closed-source library called libnc that uses vector CPU extensions for tensor operations, so I don't know how much that would help.

I'm pretty sure you'd still need a compatible CPU.
