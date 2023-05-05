From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gajim_1.6.1_=E2=86=92_1.7.3?=
Date: Fri, 05 May 2023 06:51:01 +0000
Message-ID: <229934.c1535796870@nixpkgs.nixlore.dev>
In-Reply-To: <229934@nixpkgs.nixlore.dev>
References: <229934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229934#issuecomment-1535796870
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New sha256 hash, but it doesn’t _just_ work with a version bump because they changed something with the build setup.

```nix
{
  src = fetchurl {
    url = "https://gajim.org/downloads/${lib.versions.majorMinor version}/gajim-${version}.tar.gz";
    sha256 = "t8yzWfdsY8pXye7Dn5hME0bOHgf+MzuyVY3hweXc0xg=";
  };
}
```
