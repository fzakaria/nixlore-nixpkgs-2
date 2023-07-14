From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Fri, 14 Jul 2023 22:20:14 +0000
Message-ID: <243533.c1636506566@nixpkgs.nixlore.dev>
In-Reply-To: <243533@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#issuecomment-1636506566
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I was thinking of adding it to linux.nix but the issue is that some IDE's dont have remote dev support such as the community editions of intellij and pycharm.

> why is this a problem?

I am not entirely sure why, but if `REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS` is 0 when the IDE launches, it will not work. It was my preffered method, because doing it like that would mean no patch was needed at all, but whenever I would set it to 0 it wouldn't even boot the server anymore.
