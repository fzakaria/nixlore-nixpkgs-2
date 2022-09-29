From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor on aarch64 is built without libseccomp (just for tracking; waiting for upstream sandbox fix)
Date: Thu, 29 Sep 2022 14:18:49 +0000
Message-ID: <193526.c1262353492@nixpkgs.nixlore.dev>
In-Reply-To: <193526@nixpkgs.nixlore.dev>
References: <193526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193526#issuecomment-1262353492
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to tor/default.nix:

```
# sandbox is broken on aarch64-linux https://gitlab.torproject.org/tpo/core/tor/-/issues/40599
```

But the upstream issue is now closed and hopefully the latest stable release already contains the fix. Will check and send PR if that's the case.
