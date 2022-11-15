From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Tue, 15 Nov 2022 13:50:40 +0000
Message-ID: <200470.c1315337446@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1315337446
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the hash mismatch issue is happening again ([one](https://logs.nix.ci/?key=nixos/nixpkgs.200470&attempt_id=8bdca679-b95d-49b9-b438-c909013a8805), [two](https://logs.nix.ci/?key=nixos/nixpkgs.200470&attempt_id=6f65f835-8f3c-4fdd-af33-ecace9e5b221)).

I have access to one of the boxes it failed on, so maybe I'll be able to get there in time to deduce if it's an issue I can fix or not (e.g. if it's a filesystem issue due to multithreading I may just make it single threaded; since it's only failing on some of the boxes, this seems likely).
