From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.progressbar2: Fix checkPhase
Date: Thu, 25 Jun 2020 14:12:37 +0000
Message-ID: <91493.c649569136@nixpkgs.nixlore.dev>
In-Reply-To: <91493@nixpkgs.nixlore.dev>
References: <91493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91493#issuecomment-649569136
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this doesn't build for `python2`:

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 91493"
[...]
3 packages failed to build:
python27Packages.progressbar2 python37Packages.baselines truvari

2 packages built:
python37Packages.progressbar2 python38Packages.progressbar2
```

I don't know how to fix that.
