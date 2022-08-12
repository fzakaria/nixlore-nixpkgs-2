From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.14.6 -> 1.15.0
Date: Fri, 12 Aug 2022 22:59:53 +0000
Message-ID: <186324.c1213577165@nixpkgs.nixlore.dev>
In-Reply-To: <186324@nixpkgs.nixlore.dev>
References: <186324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186324#issuecomment-1213577165
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test failure same as [last time](https://github.com/NixOS/nixpkgs/pull/184927#issuecomment-1203889455):

```
SUMMARY: total=6; passed=5; skipped=0; failed=1; user=56.1s; system=30.6s; maxrss=26112
FAIL: xdg-desktop-portal/test-portals.test (Child process killed by signal 6)
```

The version number would previously be considered unstable but [according to Georges](https://matrix.to/#/!DFxCKzUpzBjtSORjyb:matrix.org/$BN9boyBkvjidDsM0wbd3VX9NeLPNnphTO6pM7qDSNvY?via=gnome.org&via=matrix.org&via=talk.puri.sm) it can be considered safe for packaging.

Ideally, we would switch to meson but that would require installed tests patch (https://github.com/NixOS/nixpkgs/issues/34987) and there is a dependency I am not sure about: https://github.com/flatpak/xdg-desktop-portal/pull/717/files#r944923468
