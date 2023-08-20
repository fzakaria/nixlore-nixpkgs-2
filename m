From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use pyqt6-webengine
Date: Sun, 20 Aug 2023 21:36:58 +0000
Message-ID: <250406.r1585964281@nixpkgs.nixlore.dev>
In-Reply-To: <250406@nixpkgs.nixlore.dev>
References: <250406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250406#pullrequestreview-1585964281
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch, the libs being passed in from the top-level are all from qt6, so there should be no qt5 libs included here, and this was definitely a mistake. Tested and working on NixOS.

Reviewed-by: nrdxp <nrdxp@users.noreply.github.com>
