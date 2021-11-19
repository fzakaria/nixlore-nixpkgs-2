From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Fri, 19 Nov 2021 17:47:10 +0000
Message-ID: <144627.c974279196@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-974279196
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/158397595

This seems like a really strange failure: the job is failed, but the build result is available in cache

```
nix build /nix/store/zc3v69cd7383gw6dciv16farq5mr9nd4-rygel-0.40.2
```

succeeds.

[#zhfmsk](https://nixhax.github.io/zhf-21.11/index.en.html)

P.S. @jonringer just restarted the job and it's immediately successful!
