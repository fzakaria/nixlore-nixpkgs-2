From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeltachat: 1.79.0 -> 1.80.0
Date: Thu, 05 May 2022 21:09:46 +0000
Message-ID: <171695.c1119048365@nixpkgs.nixlore.dev>
In-Reply-To: <171695@nixpkgs.nixlore.dev>
References: <171695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171695#issuecomment-1119048365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set `doCheck = true` I get
```
   Compiling deltachat v1.80.0 (/build/source)
    Finished test [unoptimized] target(s) in 9m 50s
     Running unittests (/build/source/target/debug/deps/deltachat-e0482a712971bddf)
error: Unrecognized option: 'target'
error: test failed, to rerun pass '--lib'
```
@happysalada Do you know how to fix this?
