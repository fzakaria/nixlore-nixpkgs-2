From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: 0.9.9 -> 0.9.10
Date: Tue, 20 Dec 2022 17:14:53 +0000
Message-ID: <206860.c1359795178@nixpkgs.nixlore.dev>
In-Reply-To: <206860@nixpkgs.nixlore.dev>
References: <206860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206860#issuecomment-1359795178
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added patch [0001-libfaketime.c-wrap-timespec_get-in-TIME_UTC-macro.patch](https://github.com/NixOS/nixpkgs/pull/206860/commits/aa023bea56f9b5a7f8a6984ff0ff18b7c7713780#diff-1fc75addc9b6e0f7e011a9cffb5f500147df00040942071826f00b960c8c225a) to fix source not building on `x86_64-darwin`; but maybe it'd be better to wait for upstream to merge the [PR](https://github.com/wolfcw/libfaketime/pull/415).
