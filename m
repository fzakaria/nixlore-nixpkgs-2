From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: init at 0.0.2
Date: Mon, 03 Jan 2022 15:53:12 +0000
Message-ID: <153333.c1004184480@nixpkgs.nixlore.dev>
In-Reply-To: <153333@nixpkgs.nixlore.dev>
References: <153333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153333#issuecomment-1004184480
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run it, it's only a black screen, with this error:
```
[ERROR:flutter/lib/ui/ui_dart_state.cc(209)] Unhandled Exception: ProcessException: Failed to find "xdg-user-dir" in the search path.
  Command: xdg-user-dir
```
After I install xdg-user-dirs (so please add that dependency to the wrapper 😄) and create the ~/Documents dir it runs fine though
