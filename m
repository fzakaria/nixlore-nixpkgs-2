From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workstyle: 0.2.1 -> unstable-2021-05-09
Date: Fri, 01 Oct 2021 08:52:44 +0000
Message-ID: <121628.c932045651@nixpkgs.nixlore.dev>
In-Reply-To: <121628@nixpkgs.nixlore.dev>
References: <121628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121628#issuecomment-932045651
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/backports I think this should be backported. Currently if I run `nix run nixpkgs#workstyle` on 21.05 I get the following result:
```
thread 'main' panicked at 'attempted to leave type `linked_hash_map::Node<std::string::String, value::Value>` uninitialized, which is invalid', /build/rustc-1.52.1-src/library/core/src/mem/mod.rs:660:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
Can I just add the backport label myself or should I leave that to the backport team?
