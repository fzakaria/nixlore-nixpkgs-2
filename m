From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sickgear:_0.24.15_=E2=86=92_0.25.11?=
Date: Fri, 15 Oct 2021 09:49:06 +0000
Message-ID: <141654.c944157222@nixpkgs.nixlore.dev>
In-Reply-To: <141654@nixpkgs.nixlore.dev>
References: <141654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141654#issuecomment-944157222
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might actually be a little outside my wheelhouse. I'm just not familiar enough with building python packages to be confident that I'm doing it right. I'm happy to keep trying though, it would be good to learn.
But I just want to make sure I'm not heading off in the wrong direction.
The new packaging they use uses a setup.py and requirements.txt.
The dependencies are pinned to specific versions in requirements.txt. (all dependencies are == "some.ver")
Is it better to override their version, or override the available nixpkgs versions, or somehow just pip install the requirements? I just don't know!
