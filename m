From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: improve cross-compilation of extension modules, fixes #91171
Date: Sun, 21 Jun 2020 13:12:48 +0000
Message-ID: <91178.c647126613@nixpkgs.nixlore.dev>
In-Reply-To: <91178@nixpkgs.nixlore.dev>
References: <91178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91178#issuecomment-647126613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't mean we need to enforce that shortcoming when we can avoid it.

It should be easy enough to whatever one wants to use instead of `nix-shell` to also just export LDSHARED, CC, and CXX accordingly.
