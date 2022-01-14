From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad: 6.0.0 -> 6.0.1
Date: Fri, 14 Jan 2022 02:54:45 +0000
Message-ID: <154973.c1012703426@nixpkgs.nixlore.dev>
In-Reply-To: <154973@nixpkgs.nixlore.dev>
References: <154973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154973#issuecomment-1012703426
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review
```
1 package failed to build:
python310Packages.kicad

5 packages built:
kicad kicad-small kicad-unstable kicad-unstable-small python39Packages.kicad
```
failure is due to `python310.pkgs.wxPython_4_1` failing to build
