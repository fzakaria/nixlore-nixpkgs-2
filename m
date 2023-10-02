From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 22:13:59 +0000
Message-ID: <258301.c1743844377@nixpkgs.nixlore.dev>
In-Reply-To: <258301@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#issuecomment-1743844377
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `autoreconfHook` I'm able to skip the `patchShebangs` and seemingly the in-tree SDL_NET.

Much cleaner build now. No need for `file` or `which`.

I also added ffmpeg for video capture as per the [build instructions](https://github.com/joncampbell123/dosbox-x/blob/master/BUILD.md)
