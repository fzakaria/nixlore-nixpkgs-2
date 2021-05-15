From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: fix build failure with ffmpeg 4.4
Date: Sat, 15 May 2021 09:37:00 +0000
Message-ID: <123068.c841630400@nixpkgs.nixlore.dev>
In-Reply-To: <123068@nixpkgs.nixlore.dev>
References: <123068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123068#issuecomment-841630400
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I hope it won't be crashing with double-free errors or something.

`avformat_free_context()` doesn't seem to touch `pb`, so it should be fine.
