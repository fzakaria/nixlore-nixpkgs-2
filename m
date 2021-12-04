From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.56.1 -> 1.57.0
Date: Sat, 04 Dec 2021 19:37:39 +0000
Message-ID: <148358.c986081970@nixpkgs.nixlore.dev>
In-Reply-To: <148358@nixpkgs.nixlore.dev>
References: <148358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148358#issuecomment-986081970
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > rav1e
>
> Still an issue after: #148575 ?

`rav1e-0.5.0` looks better, but still fails 2 tests:
```
rav1e> failures:
rav1e>     src/api/context.rs - api::context::Context<T>::receive_packet (line 204)
rav1e>     src/api/context.rs - api::context::Context<T>::receive_packet (line 229)
rav1e> test result: FAILED. 4 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 14.40s
```
