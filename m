From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopenssl: skip test that fails on i686
Date: Mon, 14 Dec 2020 23:16:44 +0000
Message-ID: <106810.r551973529@nixpkgs.nixlore.dev>
In-Reply-To: <106810@nixpkgs.nixlore.dev>
References: <106810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106810#pullrequestreview-551973529
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Build fails on x86-64-linux for obvious reasons: I'm not an i686 machine... Don't have a way to test build otherwise.

```
error: a 'i686-linux' with features {} is required to build '/nix/store/kw61807r41my731ps4hml21g89a3pfdn-python3.8-pyOpenSSL-20.0.0.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
https://github.com/NixOS/nixpkgs/pull/106810
2 packages failed to build:
esphome platformio
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
