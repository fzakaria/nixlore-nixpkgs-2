From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Fri, 10 Sep 2021 18:05:17 +0000
Message-ID: <114449.c917104901@nixpkgs.nixlore.dev>
In-Reply-To: <114449@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#issuecomment-917104901
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix is lazy, so `passthru` stuff can be used without building the derivation to which it is attached. `gerbil-support` makes sense, too, of course. I don't have strong opinions here, I just want to avoid global `lib` changes that are large enough to be controversial.
