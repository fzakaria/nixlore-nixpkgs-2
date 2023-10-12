From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: 3.71.16 -> 3.80.17
Date: Thu, 12 Oct 2023 03:25:15 +0000
Message-ID: <259636.c1758853655@nixpkgs.nixlore.dev>
In-Reply-To: <259636@nixpkgs.nixlore.dev>
References: <259636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259636#issuecomment-1758853655
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! Once this merges, I also have another PR I'll open that should fix the wrapper so that this correctly passes the right flags for Wayland, which the current version doesn't do because it's using the QT mkDerivation which uses the binary wrapper instead of the shell wrapper.
