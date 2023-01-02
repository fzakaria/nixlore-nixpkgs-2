From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker: init at 1.22.1226
Date: Mon, 02 Jan 2023 16:39:23 +0000
Message-ID: <205172.c1369082256@nixpkgs.nixlore.dev>
In-Reply-To: <205172@nixpkgs.nixlore.dev>
References: <205172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205172#issuecomment-1369082256
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, I've been wanting to try GridTracker for a while! I've added my review and suggested changes. However, there is one remaining issue that may be specific to NixOS or my own setup, or it could be a bug in GridTracker itself, which seems less likely. When I close the application via the X button in the GNOME titlebar rather than CTRL-C in the console, the chromium/nw.js process continues to run and consumes an entire CPU core (its name shows as `exe` in `top`). I'm curious if anyone else can reproduce this behavior. I only found this one old GitHub issue pertaining to this issue that may or may not be relevant: https://github.com/nwjs/nw.js/issues/6549. If something like that solves the issue we could possibly include a patch for it.
