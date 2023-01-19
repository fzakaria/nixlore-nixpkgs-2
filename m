From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: worth using `--enable-alt-array-implementation` in bash 5.2+?
Date: Thu, 19 Jan 2023 01:16:15 +0000
Message-ID: <211490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211490
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read over the [short release notes](https://tiswww.case.edu/php/chet/bash/NEWS) for bash 5.2 since I noticed it's recently become the default in nixpkgs and noticed the following:

```
u. There is an alternate array implementation, selectable at `configure' time,
   that optimizes access speed over memory use (use the new configure
    --enable-alt-array-implementation option).
```

I haven't played with the feature yet, but IIRC stdenv and other shell builders make extensive use of arrays--so it _might_ be interesting to see what this speed/performance tradeoff is like at nixpkgs-scale?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211490
