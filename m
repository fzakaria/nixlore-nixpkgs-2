From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 17 Jan 2023 00:35:37 +0000
Message-ID: <200788.c1384699540@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#issuecomment-1384699540
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao good idea, but i get this error:
```
error[E0658]: custom discriminant values are not allowed in enums with tuple or struct variants
  --> crates/turbo-tasks/src/no_move_vec.rs:23:12
   |
23 |     None = 0,
   |            ^ disallowed custom discriminant
24 |     Some(T),
   |     ------- tuple variant defined here
   |
   = note: see issue #60553 <https://github.com/rust-lang/rust/issues/60553> for more information
   = help: add `#![feature(arbitrary_enum_discriminant)]` to the crate attributes to enable
```
