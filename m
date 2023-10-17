From: "lunaticare" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Tue, 17 Oct 2023 21:38:17 +0000
Message-ID: <244417.c1767231149@nixpkgs.nixlore.dev>
In-Reply-To: <244417@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#issuecomment-1767231149
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lunaticare Maybe you could test this on aarch64-darwin?

@Luz Test are failing:
```
thread 'tests::e2e::test_clone' panicked at 'called `Result::unwrap()` on an `Err` value: Io(Error { kind: InvalidInput, message: "path must be shorter than SUN_LEN" })', radicle-node/src/test/environment.rs:371:10
```

Full build log https://pastebin.com/pwhnS2fS
