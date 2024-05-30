From: "chiefnoah" <chiefnoah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Thu, 30 May 2024 14:29:54 +0000
Message-ID: <249388.c2139703440@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-2139703440
X-GitHub-Login: chiefnoah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to the "zen" kernel instead (it seemed easier than trying to pin an older point release) and issue is gone, so most definitely a kernel issue. I'll wait for the latest 6.1 point release to become available and see if that resolves it before I submit a bug report to the LKML
