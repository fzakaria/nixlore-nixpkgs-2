From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convos: fix tests
Date: Sat, 18 Jul 2020 17:21:17 +0000
Message-ID: <93419.c660514006@nixpkgs.nixlore.dev>
In-Reply-To: <93419@nixpkgs.nixlore.dev>
References: <93419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93419#issuecomment-660514006
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review build fails with:

```
#   Failed test 'similar match for JSON Pointer "/disk_usage/dev"'
#   at t/web-admin.t line 28.
#                   'rpool/local/root'
#     doesn't match '(?^:/dev/)'
Use of uninitialized value in pattern match (m//) at /build/source/blib/lib/Convos/Controller/Admin.pm line 50.
# Looks like you failed 1 test of 63.
t/web-admin.t .................... Dubious, test returned 1 (wstat 256, 0x100)
Failed 1/63 subtests 
t/web-base-url.t ................. 1/? [2020-07-18 17:19:56.43523] [802] [error] [OJICQax7] X-Request-Base header was seen, but CONVOS_REVERSE_PROXY is not set
```
