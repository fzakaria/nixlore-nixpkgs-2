From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.44.0 -> 0.60.0
Date: Thu, 24 Mar 2022 10:35:01 +0000
Message-ID: <165473.c1077479242@nixpkgs.nixlore.dev>
In-Reply-To: <165473@nixpkgs.nixlore.dev>
References: <165473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165473#issuecomment-1077479242
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going from https://github.com/NixOS/nixpkgs/pull/164352#issuecomment-1068700121, this is just an issue of time.

Rust 1.59 has been merged to staging, and should enter master soon/at some point, see: https://nixpk.gs/pr-tracker.html?pr=161726

Once that is done, this PR should just compile, without the oxalica-overlay (which is probably forbidden in nixpkgs).

For testing, I think it should be possible to checkout staging and apply this PR there, and since Rust 1.59 is already available there it should already compile. Just guessing here, though. Waiting a few more days for Rust 1.59 in master should also be no problem I'd think :)

Edit: For reference, I *think* this is the MR that will merge `staging-next` with Rust 1.59 into master: https://github.com/NixOS/nixpkgs/pull/165406
