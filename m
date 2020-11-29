From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: add update script
Date: Sun, 29 Nov 2020 16:17:45 +0000
Message-ID: <105296.c735418327@nixpkgs.nixlore.dev>
In-Reply-To: <105296@nixpkgs.nixlore.dev>
References: <105296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105296#issuecomment-735418327
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't find it on the server list anymore though. Did you update to 1.1.2 already? I'm only seeing 1.1.2 servers.

I haven't touched since august...

looks like it's borked:
```
Nov 17 02:28:51 nixos factorio[8500]: 2618793.079 Error HttpSharedState.cpp:136: CURL failed: code:28, 1c; Operation too slow. Less than 1 bytes/sec transferred the last 20 seconds
Nov 17 02:28:51 nixos factorio[8500]: 2618793.079 Info MatchingServer.cpp:171: Failed to sendHeartbeat to the multiplayer matching server: Download failed (status code 520): failed to parse JSON response: Unexpected character (O) at ?:1
Nov 17 02:28:51 nixos factorio[8500]: JSON: Operation too slow. Less than 1 bytes/sec transferred the last 20 seconds
Nov 17 02:29:22 nixos factorio[8500]: 2618823.632 Error HttpSharedState.cpp:136: CURL failed: code:28, 1c; Resolving timed out after 30553 milliseconds
Nov 17 02:29:52 nixos factorio[8500]: 2618854.188 Error HttpSharedState.cpp:136: CURL failed: code:28, 1c; Resolving timed out after 30552 milliseconds
Nov 17 02:30:07 nixos factorio[8500]: 2618869.104 Info ServerMultiplayerManager.cpp:701: Matching server connection resumed
```
