From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix epub-viewer
Date: Sat, 15 Oct 2022 09:21:41 +0000
Message-ID: <195460.c1279703654@nixpkgs.nixlore.dev>
In-Reply-To: <195460@nixpkgs.nixlore.dev>
References: <195460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195460#issuecomment-1279703654
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some discussion [at discourse](https://discourse.nixos.org/t/why-is-qt6-qtwebengine-failing-ulimit-n/19539/10) about this issue.

For a quick fix you can just remove `pyqt6-webengine` from the build inputs (most of the functionality should work without it).
