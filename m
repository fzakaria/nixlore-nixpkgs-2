From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tor-browser-bundle-bin`: error: hash mismatch in Russia
Date: Sun, 26 Dec 2021 23:43:01 +0000
Message-ID: <152281.c1001257472@nixpkgs.nixlore.dev>
In-Reply-To: <152281@nixpkgs.nixlore.dev>
References: <152281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152281#issuecomment-1001257472
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that the mirrors are tried only in case the *download* fails.  What you're seeing is what I'd expect if a listed mirror is serving bogus data (for whatever reason).

As a workaround I'd manually add the source from the alternate location to my store.

Perhaps the EFF mirror could be made the primary, if it's less likely to be tampered with (and is reliable).
