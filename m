From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igmpproxy: 0.2.1 -> 0.3
Date: Thu, 21 Jan 2021 09:02:04 +0000
Message-ID: <109865.c764487405@nixpkgs.nixlore.dev>
In-Reply-To: <109865@nixpkgs.nixlore.dev>
References: <109865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109865#issuecomment-764487405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog
```
Changes since 0.2.1:

Show error message when maximum number of multicast groups were exceeded and hint for linux systems how to increase this limit
Improve downstream host tracking for quickleave mode via hashing table with MurmurHash3 hash function and pseudorandom seed
Fix compilation on FreeBSD
Use only one mrouter socket also for sending join/leave messages to upstream router
```
