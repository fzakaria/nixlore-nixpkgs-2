From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.diskdev_cmds: fix build on m1 by bumping xnu version
Date: Sun, 16 Jan 2022 04:32:36 +0000
Message-ID: <155077.c1013809182@nixpkgs.nixlore.dev>
In-Reply-To: <155077@nixpkgs.nixlore.dev>
References: <155077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155077#issuecomment-1013809182
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl I ended up just pulling the latest xnu tarball for the headers, so this shouldn't cause any issues for x86_64-darwin. `xnu` still doesn't build on M1 but that seems out of the scope of this PR.

That's fine. Judging from reduced number of rebuilds, this should just work.

@GrahamcOfBorg build darwin.diskdev_cmds
