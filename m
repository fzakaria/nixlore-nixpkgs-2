From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portals: point $XDG_DESKTOP_PORTAL_DIR at the current system
Date: Sun, 16 Oct 2022 16:37:29 +0000
Message-ID: <186857.c1280005026@nixpkgs.nixlore.dev>
In-Reply-To: <186857@nixpkgs.nixlore.dev>
References: <186857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186857#issuecomment-1280005026
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When would you expect them to be reloaded other than on activation?

Perhaps I wasn't clear enough, what I meant is that they're only reloaded, not started or stopped. Stopped services stay stopped and running ones continue to run.

 > Would not that also not reload the services

Neither does the other solution.

> in addition to worsening the global contamination?

There's no worsening happening here. The amount of global variables stays the same. What's changed is that one of them is slightly more flexible now.
