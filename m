From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 0.19.2 -> 0.20
Date: Mon, 20 Jun 2022 08:07:51 +0000
Message-ID: <178259.c1160112977@nixpkgs.nixlore.dev>
In-Reply-To: <178259@nixpkgs.nixlore.dev>
References: <178259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178259#issuecomment-1160112977
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working in a temporary branch [freecad-wip](https://github.com/NixOS/nixpkgs/compare/master...panicgh:freecad-wip). Basically, I updated pyside2 5.15.2 -> 5.15.5 and removed the pinning to python3Packages.boost169 from freecad.

I'll create a PR for pyside2 to python-updates and when that got through, we update freecad. What do you think?
