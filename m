From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pystray: Add appindicator support
Date: Sun, 06 Nov 2022 11:50:11 +0000
Message-ID: <199761.c1304782357@nixpkgs.nixlore.dev>
In-Reply-To: <199761@nixpkgs.nixlore.dev>
References: <199761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199761#issuecomment-1304782357
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thats because just like `jellyfin-mpv-shim` the GitHub release does not contain the shaderpack by default, the archive uploaded to [pypi](https://pypi.org/project/plex-mpv-shim/) does.

@jojosch Any feedback on the current changes of this PR, as this seems seems out of scope. ofborg seems to be happy now too.

If `plex-mpv-shim` showed a tray icon there should be no regression introduced, something I assume since it did not throw an error.
