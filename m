From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Thu, 24 Dec 2020 09:00:41 +0000
Message-ID: <107067.c750813601@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-750813601
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it only fail on a punycode domain?

Nope, also on ordinary domains.
Still its strange that it can't find `libidn2`, since its clearly in the `buildInputs` for systemd, and the corresponding build flag is set to `true`..
