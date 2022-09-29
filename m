From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix PR #193175
Date: Thu, 29 Sep 2022 10:27:08 +0000
Message-ID: <193495.c1262081831@nixpkgs.nixlore.dev>
In-Reply-To: <193495@nixpkgs.nixlore.dev>
References: <193495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193495#issuecomment-1262081831
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tests.boot.biosCdrom on aarch64-linux Skipped — No attempt

Expected because 
```
// optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
    biosCdrom = makeBootTest "bios-cdrom" {
```
