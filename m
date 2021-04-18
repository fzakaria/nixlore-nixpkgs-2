From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior-tui: 0.10.4 -> 0.13.12
Date: Sun, 18 Apr 2021 17:47:45 +0000
Message-ID: <119806.c822031034@nixpkgs.nixlore.dev>
In-Reply-To: <119806@nixpkgs.nixlore.dev>
References: <119806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119806#issuecomment-822031034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should it crash like 
```
results/taskwarrior-tui/bin/taskwarrior-tui
                                                                                                                                                                             Backtrace omitted. Run with RUST_BACKTRACE=1 to display it.                                                                                                                   Run with RUST_BACKTRACE=full to include source snippets.
                                                                                                                                                                             The application panicked (crashed).
 called `Result::unwrap()` on an `Err` value: Unable to run `task show`.

 Caused by:
     No such file or directory (os error 2)                                                                                                                                  in src/app.rs, line 211                                                                                                                                                       thread: main
```

when starting without a config on a headless system?
