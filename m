From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sioyek build fails with mupdf 1.20.x
Date: Tue, 23 Aug 2022 14:48:08 +0000
Message-ID: <187823.c1224182374@nixpkgs.nixlore.dev>
In-Reply-To: <187823@nixpkgs.nixlore.dev>
References: <187823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187823#issuecomment-1224182374
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If supported by the upstream build system, that should not require extra efforts, just set `fetchSubmodules` and all is fine. But I just noticed that is not the case for sioyek, it's just a bunch of shell scripts... Just go for the override path is easier in this case.
