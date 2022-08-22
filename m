From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: patch out Exec's absolute path in .desktop file
Date: Mon, 22 Aug 2022 03:35:51 +0000
Message-ID: <186130.c1221759349@nixpkgs.nixlore.dev>
In-Reply-To: <186130@nixpkgs.nixlore.dev>
References: <186130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186130#issuecomment-1221759349
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mk, adding both seemed crazy so I wrote a small utility to resize pngs: https://github.com/qbit/imrsz

It clocks in at 3.7M:

```
qbit@europa[0]:~/src/imrsz(main); nix path-info -Sh .#imrsz
/nix/store/baz74avhjhaq0jg0vgipnvsy6xyiblvv-imrsz-0.1.1    3.7M
qbit@europa[0]:~/src/imrsz(main); 
```

Currently it only does PNG, but I can add other formats if needed. @alternateved if you are OK using `imrsz` for this, i'll create a PR to add it to nixpkgs. If not, should I go with `graphicsmagick`?
