From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpsoffice: don't need wrapGAppsHook nor wrapQtAppsHook & use autoPatchelfIgnoreMissingDeps
Date: Wed, 17 May 2023 05:10:03 +0000
Message-ID: <232244.c1550743064@nixpkgs.nixlore.dev>
In-Reply-To: <232244@nixpkgs.nixlore.dev>
References: <232244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232244#issuecomment-1550743064
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build nixpkgs/0293e7f20dee19e0f9a694783f8adf449539d770#wpsoffice --impure -L
wpsoffice> qtPreHook
wpsoffice> Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
error: builder for '/nix/store/nn7glg07qdfwlr2ahydrbnwrik84vywg-wpsoffice-11.1.0.11698.drv' failed with exit code 1;
       last 2 log lines:
       > qtPreHook
       > Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
       For full logs, run 'nix log /nix/store/nn7glg07qdfwlr2ahydrbnwrik84vywg-wpsoffice-11.1.0.11698.drv'.
```

It doesn't build currently. If you don't think it is ok now, better to convert to draft pr.
