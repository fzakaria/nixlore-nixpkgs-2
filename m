From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salt: 3004.1 - bugfixes
Date: Tue, 10 May 2022 00:04:39 +0000
Message-ID: <172129.c1121699353@nixpkgs.nixlore.dev>
In-Reply-To: <172129@nixpkgs.nixlore.dev>
References: <172129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172129#issuecomment-1121699353
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added last minute patch to remove `pyzmq<=20.0.0 ; python_version < "3.6"` (nixpkgs doesn't have python 3.0-3.6 anyway) it looks like there's another bug in salt around treating versions like decimals and 3.10 is considered lower than 3.6.
