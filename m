From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CSGO and other 3d games broken in Steam by commit ...
Date: Sat, 13 Jun 2020 09:24:04 +0000
Message-ID: <90229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90229
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit breaks all my 3d games in Steam. They start, they react, but graphics is terribly broken - nothing can be seen other than pink color all over sreen with some artifacts. Reverting this commit fixes the issue.

I have Intel integrated card

00:02.0 VGA compatible controller: Intel Corporation 2nd Generation Core Processor Family Integrated Graphics Controller (rev 09)


Commit 593c28b88617241a5ca69986a6aa5f57581e247a
steam: switch to the newer steam-runtime packaging
    
    Valve has started releasing tarballs of the steam runtime. It seems a
    lot easier to download and extract a single tarball than to download a
    buncha debs, extract them, and splat em around a bit.
    
    Let's just use the runtime they build. It's a buncha random binary
    packages anyway.
    
    Also, the download url for their debs broke, so there's that too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90229
