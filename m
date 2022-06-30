From: "stiglers-eponym" <stiglers-eponym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamerpresenter: use qt6
Date: Thu, 30 Jun 2022 08:03:55 +0000
Message-ID: <179654.r1024442129@nixpkgs.nixlore.dev>
In-Reply-To: <179654@nixpkgs.nixlore.dev>
References: <179654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179654#pullrequestreview-1024442129
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything seems fine, it can be built with Qt5 or Qt6. Thanks for clearing up the build file!

I experienced two problems that are probably related to my broken Nix installation or the dependencies of Qt6 multimedia:
1. In Qt6 I cannot run beamerpresenter with wayland, although I installed qt6.qtwayland. (in xwayland it works)
2. Without installing extra packages for multimedia, the program crashes when it should try to play a video.

Reviewed-by: stiglers-eponym <stiglers-eponym@users.noreply.github.com>
