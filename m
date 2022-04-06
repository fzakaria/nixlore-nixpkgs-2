From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.twisted fails to build on darwin
Date: Wed, 06 Apr 2022 15:01:40 +0000
Message-ID: <166912.c1090374714@nixpkgs.nixlore.dev>
In-Reply-To: <166912@nixpkgs.nixlore.dev>
References: <166912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166912#issuecomment-1090374714
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce - the CVE-2022-21712 patch isn't applying cleanly on 21.11: It's taken from the 22.4 release candidate, which isn't the version available on 21.11. Work will have to be done to backport the fix to the 21.7.0 base (or should we bump the twisted version in 21.11 to 22.2 with the fix?)
