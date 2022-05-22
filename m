From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Sun, 22 May 2022 11:54:06 +0000
Message-ID: <157862.c1133879256@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-1133879256
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you suggest that the best course of action here is to just set dontWrapQtApps on darwin and manually run wrapQtApp as needed?

I would suggest setting `dontWrapQtApps` on Darwin. That script will only work correctly for ELF objects on Linux.
