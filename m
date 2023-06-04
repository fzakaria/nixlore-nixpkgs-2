From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: init at 0.6.1
Date: Sun, 04 Jun 2023 16:05:57 +0000
Message-ID: <235929.c1575623944@nixpkgs.nixlore.dev>
In-Reply-To: <235929@nixpkgs.nixlore.dev>
References: <235929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235929#issuecomment-1575623944
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for now stuck on 
```
 > Caused by:
       >   process didn't exit successfully: `/build/source/quickwit/target/release/build/quickwit-ingest-api-e40e5aa9f1f8c52e/build-script-build` (exit status: 101)
       >   --- stdout
       >   cargo:rerun-if-changed=src/ingest_service.proto
       >
       >   --- stderr
       >   thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: protoc failed: src/ingest_service.proto: File does not reside within any path specified using --proto_path (or -I).  You must specify a --proto_path which encompasses this file.  Note that the proto_path must be an exact prefix of the .proto file names -- protoc is too dumb to figure out when two paths (e.g. absolute and relative) are equivalent (it's harder than you think).
       >   ', quickwit-ingest-api/build.rs:30:6
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
```

I'm going to give it some more thoughts.
