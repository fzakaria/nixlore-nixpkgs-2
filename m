From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nim2: init 2.0.0
Date: Wed, 09 Aug 2023 08:33:39 +0000
Message-ID: <246800.c1670902372@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800#issuecomment-1670902372
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> spry 0.9.0 fails to build due to: Error: undeclared identifier: 'shallowCopy'

`nim2Packages.spry` isn't going to build, but `nimPackages.spry` does.
