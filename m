From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: unvendor curl dependency
Date: Sun, 22 Aug 2021 03:31:51 +0000
Message-ID: <135030.c903207979@nixpkgs.nixlore.dev>
In-Reply-To: <135030@nixpkgs.nixlore.dev>
References: <135030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135030#issuecomment-903207979
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Do you have a particular crate in mind, that you have observed is building curl and so we can test that now it's different ?

`curl-sys`?

> * This could also potentially be done for openssl-sys, correct ?

Should be possible
https://github.com/sfackler/rust-openssl/blob/d95befdd7e90c363dc88ef3bf25cadb417335f4c/openssl-sys/build/main.rs#L51
