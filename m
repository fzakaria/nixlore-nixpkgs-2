From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.26.0 -> 0.27.0
Date: Wed, 20 Jul 2022 20:33:41 +0000
Message-ID: <182168.c1190729435@nixpkgs.nixlore.dev>
In-Reply-To: <182168@nixpkgs.nixlore.dev>
References: <182168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182168#issuecomment-1190729435
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fail for me macos 10.15 & nixos x86_64

```
builder for '/nix/store/c5xyk9v4jfpn41xn5n15wxjj33j36m2l-sequoia-0.27.0.drv' failed with exit code 101; last 10 log lines:
  failures:
      src/macros.rs - macros::assert_send_and_sync (line 134)
      src/macros.rs - macros::assert_send_and_sync (line 141)
      src/macros.rs - macros::assert_send_and_sync (line 150)
      src/macros.rs - macros::assert_send_and_sync (line 162)
      src/macros.rs - macros::time_it (line 88)

  test result: FAILED. 8 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.10s
```
