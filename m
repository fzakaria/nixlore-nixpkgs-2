From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-06-01 -> 2020-06-15 and fix version display
Date: Fri, 19 Jun 2020 09:57:52 +0000
Message-ID: <90976.c646548761@nixpkgs.nixlore.dev>
In-Reply-To: <90976@nixpkgs.nixlore.dev>
References: <90976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90976#issuecomment-646548761
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Humm… I thought about using the [git-version](https://crates.io/crates/git-version) crate (but didn't check if it allows overriding the version via an env variable), instead of implementing (and extending the logic on our own)
