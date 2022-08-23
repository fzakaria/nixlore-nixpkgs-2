From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.11.33-jupiter-3.3-2 -> 3.11.39
Date: Tue, 23 Aug 2022 03:14:48 +0000
Message-ID: <187478.r1081410990@nixpkgs.nixlore.dev>
In-Reply-To: <187478@nixpkgs.nixlore.dev>
References: <187478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187478#pullrequestreview-1081410990
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested 3.11.39 on my Steam Deck. However, when testing the trivial bump to [3.11.40](https://github.com/Plagman/gamescope/compare/3.11.39...3.11.40), the Steam Deck UI failed to launch due to some XWayland issue:

```
Aug 22 21:10:03 steamdeck gamescope-switcher-start[252338]: [2022-08-22 21:10:03] Opted in to client beta 'steamdeck_publicbeta' via beta file
Aug 22 21:10:03 steamdeck gamescope-switcher-start[252338]: You are in the 'steamdeck_publicbeta' client beta.
Aug 22 21:10:03 steamdeck gamescope-switcher-start[252338]: SteamUpdateUI: An X Error occurred
Aug 22 21:10:03 steamdeck gamescope-switcher-start[252338]: X Error of failed request:  BadValue (integer parameter out of range for operation)
Aug 22 21:10:03 steamdeck gamescope-switcher-start[252338]: Major opcode of failed request:  1 (X_CreateWindow)
```

Let merge 3.11.39 in for now.

Reviewed-by: zhaofengli <zhaofengli@users.noreply.github.com>
