From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Thu, 21 Apr 2022 15:38:42 +0000
Message-ID: <169296.c1105393492@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1105393492
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what was qtEnv for in qt-5, guess that was some qmake related legacy? I'm not seeing any reference to qt5Env in nixpkgs.

That was some legacy thing brought over from Qt 4. I think we can safely omit `qt6Env`.
