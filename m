From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-ledger: init at 0.1.2
Date: Wed, 17 May 2023 09:44:19 +0000
Message-ID: <231275.r1430250954@nixpkgs.nixlore.dev>
In-Reply-To: <231275@nixpkgs.nixlore.dev>
References: <231275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231275#pullrequestreview-1430250954
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it supposed to panick here?

```
age-plugin-ledger -l
thread 'main' panicked at 'no Ledger Nano were found', src/hid.rs:15:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

```
age-plugin-ledger -i
thread 'main' panicked at 'no Ledger Nano were found', src/hid.rs:15:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

EDIT: nevermind, just me being stupid, but I can't test it since I don't have the hardware needed for that. You can post the pr in the ready for review discourse post.
