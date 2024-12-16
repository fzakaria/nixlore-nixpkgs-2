From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.lib2geom build failure on i686
Date: Mon, 16 Dec 2024 14:02:02 +0000
Message-ID: <133444.c2545711714@nixpkgs.nixlore.dev>
In-Reply-To: <133444@nixpkgs.nixlore.dev>
References: <133444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133444#issuecomment-2545711714
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue even after the update to 1.4 

```
 > 86% tests passed, 3 tests failed out of 21
 >
 > Total Test time (real) =   3.18 sec
 >
 > The following tests FAILED:
 >       2 - angle-test (Failed)
 >        7 - elliptical-arc-test (Failed)
 >      18 - self-intersections-test (Failed)
 > Errors while running CTest
 For full logs, run 'nix log /nix/store/d12f685im5pszq6wbckzq565x18f3fqj-lib2geom-1.4.drv'.
```
