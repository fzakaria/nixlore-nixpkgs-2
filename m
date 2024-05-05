From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sun, 05 May 2024 20:00:10 +0000
Message-ID: <252838.c2094930192@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2094930192
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It only works if I don’t set LLDB_DEBUGSERVER_PATH.

Yes, I see that error with my own MRE (haha) if I set `LLDB_DEBUGSERVER_PATH` to the nix version; it works with `LLDB_DEBUGSERVER_PATH=/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/Resources/debugserver` (which I assume is the default anyway).
