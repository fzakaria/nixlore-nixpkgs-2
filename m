From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: build with Apple SDK 11.0, drop awful patches
Date: Sun, 17 Jul 2022 18:45:00 +0000
Message-ID: <181862.c1186587798@nixpkgs.nixlore.dev>
In-Reply-To: <181862@nixpkgs.nixlore.dev>
References: <181862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181862#issuecomment-1186587798
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no open-source upstream for Qt5. Would be strange to route macOS patches through KDE.

This should be a simple fix. @NixOS/darwin-maintainers, anyone has time to look into fixing the `qt515.qtbase` on `staging-next`?
