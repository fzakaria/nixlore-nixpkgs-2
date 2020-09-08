From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 14:16:27 +0000
Message-ID: <97298.r484158509@nixpkgs.nixlore.dev>
In-Reply-To: <97298@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#pullrequestreview-484158509
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [ ] Diff could use a few small improvements
* [x] Maintainer commit needs broken out separately
* [x] Build works as tested so far with ``nix-review``:

```
https://github.com/NixOS/nixpkgs/pull/97298
1 package built:
filebot
```

I do get the following warning when I run ``filebot -help`` (on Ubuntu via WSL)
```
/nix/store/...-filebot-4.9.1/opt/.filebot.sh-wrapped: line 36: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
```
