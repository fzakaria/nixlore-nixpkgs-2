From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kristall: fix build on darwin
Date: Thu, 18 Nov 2021 21:48:23 +0000
Message-ID: <146531.c973299457@nixpkgs.nixlore.dev>
In-Reply-To: <146531@nixpkgs.nixlore.dev>
References: <146531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146531#issuecomment-973299457
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build for me on nixos x86_64 now:

```
builder for '/nix/store/gcqv40a037lm05a8jqv62yjizm2cp6ka-kristall-0.3.drv' failed with exit code 1; last 3 log lines:
  qmakePrePhase
  qtPreHook
  Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
```
