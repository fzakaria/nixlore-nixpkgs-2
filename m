From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: remove link with build libcxxabi
Date: Fri, 26 Aug 2022 09:17:07 +0000
Message-ID: <185766.c1228262237@nixpkgs.nixlore.dev>
In-Reply-To: <185766@nixpkgs.nixlore.dev>
References: <185766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185766#issuecomment-1228262237
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to test this but using`llvmPackages_13.stdenv` to build `hello` doesn't surface the original error. I assume I should build a C++ package to experience the problem, any nice and small ones that are nice for testing? I tried `nix` but I'm getting a ca hash mismatch:

```
error: ca hash mismatch importing path '/nix/store/rsqipm4dcmxwg0045fms97qkn1z20l87-source';
         specified: sha256:0px2dfq1wky75hgif998cqpcz5yzjqv8gp0k47w4632l8mjjpahc
         got:       sha256:1f0hx96zaknhh7fwanycz2012j2v6jj8ifhsgn7axq96vv1zgd2g
```
