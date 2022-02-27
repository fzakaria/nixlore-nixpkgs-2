From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nheko: add QT_PLUGIN_PATH for embedded video/audio
Date: Sun, 27 Feb 2022 17:26:15 +0000
Message-ID: <160935.c1053622592@nixpkgs.nixlore.dev>
In-Reply-To: <160935@nixpkgs.nixlore.dev>
References: <160935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160935#issuecomment-1053622592
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this doesn't seem to solve the problem for me—building Nheko with with this does not let me play videos (under NixOS 21.11, Plasma, and X). 

This is probably not what's missing anyway, since the current wrapper already adds `/nix/store/lsxndpham98scmm5fvmiikkidzcz0ksc-qtbase-5.15.3-bin/lib/qt-5.15.3/plugins` to `QT_PLUGIN_PATH`. 

Unfortunately, though, I have no idea how to fix this otherwise.
