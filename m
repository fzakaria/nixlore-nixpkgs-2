From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 7.10 -> 7.11
Date: Mon, 22 Feb 2021 01:20:53 +0000
Message-ID: <113941.r594910848@nixpkgs.nixlore.dev>
In-Reply-To: <113941@nixpkgs.nixlore.dev>
References: <113941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113941#pullrequestreview-594910848
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change LGTM

Builds, seem to generally work

```
[nix-shell:~/.cache/nixpkgs-review/pr-113941]$ ipset
ipset v7.11: No command specified.
Try `ipset help' for more information.

[nix-shell:~/.cache/nixpkgs-review/pr-113941]$ ipset help
ipset v7.11

Usage: ipset [options] COMMAND
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
