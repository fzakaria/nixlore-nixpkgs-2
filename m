From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: build with libgpod
Date: Fri, 11 Mar 2022 02:23:54 +0000
Message-ID: <162952.c1064707454@nixpkgs.nixlore.dev>
In-Reply-To: <162952@nixpkgs.nixlore.dev>
References: <162952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162952#issuecomment-1064707454
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current `https://nixos.org/channels/nixos-unstable` build:
```
❯❯❯ nix path-info -S /nix/store/86jvljx65j77hj6bd66npf4pix942fdr-strawberry-1.0.2 -h
/nix/store/86jvljx65j77hj6bd66npf4pix942fdr-strawberry-1.0.2       1.2G
```
My build with libgpod:
```
❯❯❯ nix path-info -S /nix/store/5v1sfpll1xzfrhq1dha7saa33qpxc4wm-strawberry-1.0.2 -h
/nix/store/5v1sfpll1xzfrhq1dha7saa33qpxc4wm-strawberry-1.0.2       1.4G
```

So a ~200mb (17%) increase. That's roughly the difference between the build size of the derivations on `https://nixos.org/channels/nixos-21.11` and `https://nixos.org/channels/nixos-unstable`.
