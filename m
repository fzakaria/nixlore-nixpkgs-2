From: "stiglers-eponym" <stiglers-eponym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamerpresenter: use qt6
Date: Thu, 30 Jun 2022 12:53:35 +0000
Message-ID: <179654.c1171183747@nixpkgs.nixlore.dev>
In-Reply-To: <179654@nixpkgs.nixlore.dev>
References: <179654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179654#issuecomment-1171183747
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A comment to @peterhoeg's question:
Independent of Nix, there are only small differences between BeamerPresenter for Qt 5 and Qt 6:
* When playing videos in a loop in Qt 5, you might see a short black frame each time the video is restarted. In Qt 6 a different implementation of the video player avoids that. But probably this is platform dependent.
* Tablet input are handled a bit differently in Qt 5 and Qt 6. Buttons of table input devices might work better in Qt 6. However, this is not yet relevant in version 0.2.2 of BeamerPresenter.
* not relevant for Nix: In Qt>=6.3 there is the option to include Qt PDF as PDF engine.

Conclusion: Releases of BeamerPresenter should run equally well on Qt 5 and Qt 6 and differ only in very specific situations.
