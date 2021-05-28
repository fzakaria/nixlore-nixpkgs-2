From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.websockets: 8.1 -> 9.1
Date: Fri, 28 May 2021 23:19:40 +0000
Message-ID: <123283.c850717296@nixpkgs.nixlore.dev>
In-Reply-To: <123283@nixpkgs.nixlore.dev>
References: <123283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123283#issuecomment-850717296
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting a failure from `simplisafe-python` on macos 10.15 & nixos x86_64:
```
ERROR: Could not find a version that satisfies the requirement websockets<9.0,>=8.1 (from simplisafe-python)
ERROR: No matching distribution found for websockets<9.0,>=8.1
```
Edit: ah, but I notice your #121990 fixes this as it removes `websocket` as a dependency.

also `systembridge`:
```
ERROR: Could not find a version that satisfies the requirement websockets>=9.0.2 (from systembridge)
ERROR: No matching distribution found for websockets>=9.0.2
```
