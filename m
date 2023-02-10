From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Fri, 10 Feb 2023 23:10:44 +0000
Message-ID: <215626.c1426476689@nixpkgs.nixlore.dev>
In-Reply-To: <215626@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#issuecomment-1426476689
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux I get
```
error: couldn't read celeste/src/../../target/x86_64-unknown-linux-gnu/release/celeste-tray: No such file or directory (os error 2)
   --> celeste/src/launch.rs:175:25
    |
175 |         let tray_file = include_bytes!(concat!("../../target/x86_64-unknown-linux-gnu/", env!("cargoBuildType"), "/celeste-tray"));
    |                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: this error originates in the macro `include_bytes` (in Nightly builds, run with -Z macro-backtrace for more info)
```
