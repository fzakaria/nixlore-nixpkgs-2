From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.56.1 -> 1.57.0
Date: Sat, 04 Dec 2021 00:58:56 +0000
Message-ID: <148358.c985934315@nixpkgs.nixlore.dev>
In-Reply-To: <148358@nixpkgs.nixlore.dev>
References: <148358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148358#issuecomment-985934315
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rav1e-0.4.1` fails test after f56f3f7dccb39d31bee9c8f6abb4b225a2b6cd9b `rustc: 1.56.1 -> 1.57.0`:
```
$ nix build -f. rav1e -L
...
rav1e> failures:
rav1e>     src/api/config/mod.rs - api::config::Config::new_context (line 232)
rav1e>     src/api/context.rs - api::context::Context<T>::new_frame (line 41)
rav1e>     src/api/context.rs - api::context::Context<T>::receive_packet (line 197)
rav1e>     src/api/context.rs - api::context::Context<T>::receive_packet (line 222)
rav1e>     src/api/context.rs - api::context::Context<T>::send_frame (line 75)
```
