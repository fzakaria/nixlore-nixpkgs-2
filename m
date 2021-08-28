From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] D compiler update
Date: Sat, 28 Aug 2021 16:07:27 +0000
Message-ID: <135905.c907647461@nixpkgs.nixlore.dev>
In-Reply-To: <135905@nixpkgs.nixlore.dev>
References: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905#issuecomment-907647461
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building LDC works, but gives me lots of warnings like these:
```
ld: warning: building for macOS, but linking in object file (/nix/store/i63sz2d514q68n242p2w72zdrkrgd689-ldc-bootstrap-1.19.0/lib/libdruntime-ldc.a(ti_char.o)) built for free standing
```
