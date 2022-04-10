From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression on master: a 'i686-linux' with features {} is required to build ..., but I am a 'x86_64-linux'
Date: Sun, 10 Apr 2022 23:07:01 +0000
Message-ID: <168192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168192
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages fail to build on master with an obscure error like:

```
error: a 'i686-linux' with features {} is required to build '/nix/store/3vkazf8pw0bgaxqa2a9l2rhpa1f7xlwc-libva-minimal-1.8.3.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

Namely:

1. `a2ps`
2. `libva-minimal`

Could you give me any hint what should I look at?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168192
