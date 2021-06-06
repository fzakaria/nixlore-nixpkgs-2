From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 09:08:57 +0000
Message-ID: <125885.c855365752@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855365752
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should try to strip the debug info whether or not ERTS is included in the release, since stripping binaries is the default nix behaviour and leaving it might cause other issues.

Regarding the reference to erlang remaining, it might be a difference between darwin and linux? IMHO it's good enough if it works correctly on linux (just guessing that most people deploy their releases on linux)
