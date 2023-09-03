From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyfmt: 0.8.1 -> 0.10.0
Date: Sun, 03 Sep 2023 10:31:22 +0000
Message-ID: <253013.r1608498618@nixpkgs.nixlore.dev>
In-Reply-To: <253013@nixpkgs.nixlore.dev>
References: <253013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253013#pullrequestreview-1608498618
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems to be working here locally on NixOS:

```
nix run github:marsam/nixpkgs/update-rubyfmt#rubyfmt
```

I'm currently not able to test on OSX, but the changes seem sensible.
Good to see the lock file patch can be removed as well.

Any reason to keep this in draft?

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
