From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Mon, 11 Jan 2021 22:20:08 +0000
Message-ID: <97101.c758261241@nixpkgs.nixlore.dev>
In-Reply-To: <97101@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#issuecomment-758261241
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro It looks like your build machine may has run full: `wxmac` (lowest in the dependency chain, built first) succeeded, all of the dependents failed and `erlangR20` failed with

```log
install: error writing '/nix/store/z6vbsy0hv3n9wd07vkv2hbgi26f094qq-erlang-20.3.8.9/lib/erlang/lib/ssl-8.2.6.2/src/ssl_tls_dist_proxy.erl': No space left on device
```
