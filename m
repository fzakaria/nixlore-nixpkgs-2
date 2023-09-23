From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamdeck-ui: add wrapGAppsHook dependency
Date: Sat, 23 Sep 2023 09:34:36 +0000
Message-ID: <256741.c1732266810@nixpkgs.nixlore.dev>
In-Reply-To: <256741@nixpkgs.nixlore.dev>
References: <256741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256741#issuecomment-1732266810
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I fixed the double wrappers now while keeping image open working. Not sure how to exclude streamdeckc though.

```
❯ ls -la result/bin/
.r-xr-xr-x 3,8k root  1 Jan  1970  .streamdeck-wrapped
.r-xr-xr-x 3,8k root  1 Jan  1970  .streamdeckc-wrapped
.r-xr-xr-x  24k root  1 Jan  1970  streamdeck
.r-xr-xr-x  24k root  1 Jan  1970  streamdeckc
```
