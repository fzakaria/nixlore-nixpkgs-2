From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{,64,Wow}Packages: add {stable,unstable,staging}Full
Date: Sat, 06 Nov 2021 05:41:50 +0000
Message-ID: <144085.c962398947@nixpkgs.nixlore.dev>
In-Reply-To: <144085@nixpkgs.nixlore.dev>
References: <144085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144085#issuecomment-962398947
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, easy enough. Should I also add `stableFull` and `unstableFull` for completion?

```nix
  stable = base.override { wineRelease = "stable"; };
  stableFull = full.override { wineRelease = "stable"; };

  unstable = base.override { wineRelease = "unstable"; };
  unstableFull = full.override { wineRelease = "unstable"; };

  staging = base.override { wineRelease = "staging"; };
  stagingFull = full.override { wineRelease = "staging"; };
```

EDIT: `stableFull` is probably not needed, as it's the same as just `full`.
