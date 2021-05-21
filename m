From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix on darwin
Date: Fri, 21 May 2021 06:01:27 +0000
Message-ID: <123298.c845677954@nixpkgs.nixlore.dev>
In-Reply-To: <123298@nixpkgs.nixlore.dev>
References: <123298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123298#issuecomment-845677954
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjlbach I can suggest some troubleshooting steps:

1. Try building with sandbox
2. Try building with -j1
3. Build with `--option keep-failed true` and check if cmakeconfig.h is in the build directory
