From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wiimms-iso-tools: 3.02a -> 3.05a
Date: Sat, 28 Jan 2023 22:48:35 +0000
Message-ID: <213188.c1407504806@nixpkgs.nixlore.dev>
In-Reply-To: <213188@nixpkgs.nixlore.dev>
References: <213188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213188#issuecomment-1407504806
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-added the ncurses patch (I thought it was merged), as well as removed the CFLAGS (`-Wno-error=format-security` can be dropped because of the ncurses patch (not sure why it wasn't dropped when the patch was added), and upstream has fixed `-fno-common` I assume, because it works without it.)

PTAL, @nilp0inter.
