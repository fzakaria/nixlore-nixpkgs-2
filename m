From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: accept SRI in hex and base32
Date: Sat, 16 Sep 2023 20:20:13 +0000
Message-ID: <199660.c1722308320@nixpkgs.nixlore.dev>
In-Reply-To: <199660@nixpkgs.nixlore.dev>
References: <199660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199660#issuecomment-1722308320
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: In case that wasn't clear, I don't care all that much what encoding `hash` uses as long as it is:
- precisely-defined,
- adopted outside of Nix,
- not tied to specific hash functions.

Using SRI fulfills all those (so it doesn't have the issues I raised above) and is what `hash` already uses.
