From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.21.1 -> 0.23.1
Date: Sat, 23 Oct 2021 17:49:44 +0000
Message-ID: <142297.c950188301@nixpkgs.nixlore.dev>
In-Reply-To: <142297@nixpkgs.nixlore.dev>
References: <142297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142297#issuecomment-950188301
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me on nixos x86_64:

```
builder for '/nix/store/jyqy6c4z2jbwb2b1j1g3p1pbx12ywfxn-meilisearch-0.23.1.drv' failed with exit code 101; last 10 log lines:
    --- stderr
    thread 'main' panicked at 'Could not load the mini-dashboard assets: error sending request for url (https://github.com/meilisearch/mini-dashboard/releases/download/v0.1.4/build.zip): error trying to connect: dns error: failed to lookup address information: Name or service not known
  
    Caused by:
        0: error trying to connect: dns error: failed to lookup address information: Name or service not known
        1: dns error: failed to lookup address information: Name or service not known
        2: failed to lookup address information: Name or service not known', meilisearch-http/build.rs:9:44
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  warning: build failed, waiting for other jobs to finish...
  error: build failed
```

succeeds on macos 10.15 though.
