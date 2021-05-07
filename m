From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05 Feature Freeze
Date: Fri, 07 May 2021 07:07:31 +0000
Message-ID: <121972.c834122767@nixpkgs.nixlore.dev>
In-Reply-To: <121972@nixpkgs.nixlore.dev>
References: <121972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121972#issuecomment-834122767
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would also be good to fix https://github.com/NixOS/nixpkgs/issues/121994 before the freeze and/or definitely before the release. We have potentially broken Cargo hashes in Rust-based derivations.

I hope to spend some time on this today, but no guarantees :).

Edit: PR: https://github.com/NixOS/nixpkgs/pull/122016
