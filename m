From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: ffmpeg_3 -> ffmpeg
Date: Sun, 23 Jul 2023 12:30:54 +0000
Message-ID: <123607.c1646828710@nixpkgs.nixlore.dev>
In-Reply-To: <123607@nixpkgs.nixlore.dev>
References: <123607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123607#issuecomment-1646828710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we change ffmpeg to ffmpeg_4 because sound files don't work when openmw is built with ffmpeg, which is version 5.1 now, my issue is well described [here](https://forum.openmw.org/viewtopic.php?t=7734). I tested and building with ffmpeg_4 fixes the issue and sound works as expected in game.
