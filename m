From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.SharpZipLib: 0.86.0 -> 1.3.3
Date: Sun, 15 May 2022 13:37:57 +0000
Message-ID: <173147.c1126944187@nixpkgs.nixlore.dev>
In-Reply-To: <173147@nixpkgs.nixlore.dev>
References: <173147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173147#issuecomment-1126944187
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the issue is fixed by https://github.com/icsharpcode/SharpZipLib/commit/5c3b293de5d65b108e7f2cd0ea8f81c1b8273f78 and https://github.com/icsharpcode/SharpZipLib/commit/a0e96de70b5264f4c919b09253b1522bc7a221cc so we might want to check if we apply those on the 0.86.0 release for the backport on 21.11
