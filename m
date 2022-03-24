From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sfxr and sfxr-qt segfault when the gui is run
Date: Thu, 24 Mar 2022 17:43:04 +0000
Message-ID: <165010.c1077878891@nixpkgs.nixlore.dev>
In-Reply-To: <165010@nixpkgs.nixlore.dev>
References: <165010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165010#issuecomment-1077878891
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz FYI I ran into this recently after bumping `sfxr-qt` as well. [Deleting `~/.cache/sfxr-qt` fixed the issue.](https://github.com/NixOS/nixpkgs/issues/127324#issuecomment-905900258) Must be some sort of Qt caching? I'm not too familiar with Qt.
