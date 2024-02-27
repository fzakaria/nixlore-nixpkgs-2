From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 11:02:47 +0000
Message-ID: <200941.r1903168397@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#pullrequestreview-1903168397
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few points to get started on.

Could you also please rebase into a few atomic commits, something like:

```
maintainers: add BrinkOfBailout
keyoxide-web: init at 3.4.18
nixos/keyoxide-web: init
nixosTests.keyoxide-web: init
```

The full guidelines are [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

Shout if any of this doesn't make sense!
