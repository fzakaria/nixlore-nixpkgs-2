From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable-cargo-wrapper: don't wrap if cargo-auditable is meta.broken
Date: Wed, 23 Aug 2023 20:29:13 +0000
Message-ID: <250615.c1690594048@nixpkgs.nixlore.dev>
In-Reply-To: <250615@nixpkgs.nixlore.dev>
References: <250615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250615#issuecomment-1690594048
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I ask why you would need to globally turn of cargo-auditable?

Because I don't want to use it.

Also, like so many things related to cargo, it duplicates functionality that nix already provides.  And does so quite poorly.
