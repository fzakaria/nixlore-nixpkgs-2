From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Mon, 12 Jul 2021 16:39:06 +0000
Message-ID: <129503.c878427207@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-878427207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite plainly, this increases the workload of the people that backport this into stable releases.

We are already carrying a custom version of `rust-cbindgen` and `nss` into stable releases, and now we are supposed to add a custom `rustc` version into the mix. :disappointed:
