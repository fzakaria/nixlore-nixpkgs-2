From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: fix dynamic library loading, wrap for cross-compilation
Date: Mon, 24 Aug 2020 20:48:03 +0000
Message-ID: <95692.c679357928@nixpkgs.nixlore.dev>
In-Reply-To: <95692@nixpkgs.nixlore.dev>
References: <95692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95692#issuecomment-679357928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now Nimble gives me the dreaded `Invalid section: .` error:
```
     Error: Could not validate package:
        ... Could not read package info file in /home/repo/nimpkgs/geminim/geminim.nimble;
        ...   Reading as ini file failed with:
        ...     Invalid section: .
        ...   Evaluating as NimScript file failed with:
        ...     /home/repo/nimpkgs/geminim/geminim_20571.nims(5, 22) Warning: imported and not used: 'strutils' [UnusedImport]
        ... printPkgInfo() failed.
```
