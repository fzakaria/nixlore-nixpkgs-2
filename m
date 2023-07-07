From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Fri, 07 Jul 2023 12:16:17 +0000
Message-ID: <241458.c1625328945@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#issuecomment-1625328945
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch should fix it:

```
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/python-poetry/poetry/pull/8055/commits/a5a6df8d8792a8ae47f1d1b57b439dee3ee4d64f.patch";
+      hash = "sha256-c2IYrdc2RaGZupRH2n26Rr2eUpDPV87Aw/P3x54j6ts=";
+    })
+  ];
```
