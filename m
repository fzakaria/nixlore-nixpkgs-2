From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix epub-viewer
Date: Tue, 11 Oct 2022 08:33:19 +0000
Message-ID: <195460.c1274309221@nixpkgs.nixlore.dev>
In-Reply-To: <195460@nixpkgs.nixlore.dev>
References: <195460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195460#issuecomment-1274309221
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the inconvenience, i missed that when updating `calibre` and thanks for fixing the issue.

I think we can remove the fallowing reference to `pyqtwebengine` because it only provides python bindings for `Qt5`:
https://github.com/NixOS/nixpkgs/blob/ef0ed284ea6ce8d14de9575d1962e70590c29bfe/pkgs/applications/misc/calibre/default.nix#L127-L131
