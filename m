From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Channels blocked by `nixos.ova` failing?
Date: Sun, 16 Aug 2020 10:38:58 +0000
Message-ID: <95577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95577
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build fails and blocks the nixos-unstable from progressing: https://hydra.nixos.org/build/125499777/nixlog/1/tail It failed previous evaluations as well but I tested this command just a few hours ago on latest master and it didn't fail:

```
nix-build nixos/release.nix -A ova
```

**To Reproduce**

I know I can `curl https://hydra.nixos.org/build/125499777/reproduce | bash` but I'm not sure how to find the latest commit sha with it this fails.

**Expected behavior**

Channels progress.

**Additional context**
I hope the other jobs currently marked as "cancelled" will pass eventually.

**Notify maintainers**

IDK :/.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95577
