From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.34.0 -> 1.37.0
Date: Sun, 16 Apr 2023 09:25:54 +0000
Message-ID: <224621.c1510218784@nixpkgs.nixlore.dev>
In-Reply-To: <224621@nixpkgs.nixlore.dev>
References: <224621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224621#issuecomment-1510218784
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussions in `#infra:nixos.org`, for now we use logs.ofborg.org (yeah you need to manually replace the URLs).

---

For [aarch64-linux](https://logs.ofborg.org/?key=nixos/nixpkgs.224621&attempt_id=51bf22c7-bbb5-47c2-b7d7-e99fd7759777), the builder has no enough RAM:

```
g++: fatal error: Killed signal terminated program cc1plus
```

For [aarch64-darwin](https://logs.ofborg.org/?key=nixos/nixpkgs.224621&attempt_id=39577066-c47f-485d-9cc3-dc9d9fbb4a1a), it's a timeout:

```
error: building of '/nix/store/9bnfqd1drr2b0vfaj42xrs72qhiyg5ax-circt-1.37.0.drv!out' from .drv file timed out after 3600 seconds
```

I guess if nixpkgs-review is happy here, it should be fine.
