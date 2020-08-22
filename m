From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 22 Aug 2020 22:10:31 +0000
Message-ID: <96005.c678701140@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-678701140
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Strictly speaking the `compressor` option is marked as internal, so breaking it should not need documentation? On the other hand I can imagine people actually use this option, internal or not.

Yeah, I don't see why it should be internal. I'd say we should remove the internal flag and document the breakage since users are definitely using the option.
