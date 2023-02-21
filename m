From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termusic: 0.7.8 -> 0.7.9
Date: Tue, 21 Feb 2023 17:24:45 +0000
Message-ID: <217429.c1438846086@nixpkgs.nixlore.dev>
In-Reply-To: <217429@nixpkgs.nixlore.dev>
References: <217429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217429#issuecomment-1438846086
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately:

```
$ result/bin/termusic   
thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', src/config/mod.rs:65:24
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

However, as the previous update has been on master for a month, I assume that most users do not have the problem. Do you think I should merge this one?
