From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 15 Dec 2021 10:54:36 +0000
Message-ID: <91218.c994673002@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-994673002
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my tests on plasma wayland on unstable:
* Chromium seems to work on individual windows, but fullscreen reports a black screen
* Firefox and obs do not work without https://github.com/NixOS/nixpkgs/pull/148344 ,but with they can still share individual windows only, like chromium. Also other have reported that the video stream can get distorted even with the fix
