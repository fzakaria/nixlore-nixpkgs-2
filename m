From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix source exceeding output limit
Date: Mon, 29 Mar 2021 11:41:58 +0000
Message-ID: <117923.c809310829@nixpkgs.nixlore.dev>
In-Reply-To: <117923@nixpkgs.nixlore.dev>
References: <117923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117923#issuecomment-809310829
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I only figured It's related to the qmake build system and not
chromium itself. The space and time needed to build this package is too
insane for me to investigate this further.

Besides, fetchgit is already stripping down the .git directory to a bare
minimum, so it's not much of an issue.
