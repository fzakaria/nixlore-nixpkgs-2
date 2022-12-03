From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: reorder git-and-tools expressions
Date: Sat, 03 Dec 2022 08:38:00 +0000
Message-ID: <202465.c1336114733@nixpkgs.nixlore.dev>
In-Reply-To: <202465@nixpkgs.nixlore.dev>
References: <202465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202465#issuecomment-1336114733
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, this didn't just reorder the lines, probably just due to "conflicts" accumulated over time.  Example:
```diff
-  subsurface = libsForQt5.callPackage ../applications/misc/subsurface { };
+  subsurface = libsForQt514.callPackage ../applications/misc/subsurface { };
```
