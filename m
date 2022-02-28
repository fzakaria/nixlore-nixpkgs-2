From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] treewide: some desktop file cleanups
Date: Mon, 28 Feb 2022 16:07:36 +0000
Message-ID: <161374.c1054412584@nixpkgs.nixlore.dev>
In-Reply-To: <161374@nixpkgs.nixlore.dev>
References: <161374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161374#issuecomment-1054412584
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
these 2 derivations will be built:
  /nix/store/1iiakhv3l2cchhbf9z6s64jpqm5wad1h-PrusaSlicer-G-code-Viewer.desktop.drv
  /nix/store/b53py1ghfr4infy3w74lckcqqcsqk0rm-prusa-slicer-2.4.0.drv
building '/nix/store/1iiakhv3l2cchhbf9z6s64jpqm5wad1h-PrusaSlicer-G-code-Viewer.desktop.drv'...
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: G-code: command not found
error: builder for '/nix/store/1iiakhv3l2cchhbf9z6s64jpqm5wad1h-PrusaSlicer-G-code-Viewer.desktop.drv' failed with exit code 127
error: 1 dependencies of derivation '/nix/store/b53py1ghfr4infy3w74lckcqqcsqk0rm-prusa-slicer-2.4.0.drv' failed to build
```

I wonder if this change somehow broke `prusa-slicer`.
