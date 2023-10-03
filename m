From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix build without cloud support
Date: Tue, 03 Oct 2023 14:04:36 +0000
Message-ID: <258801.c1745049233@nixpkgs.nixlore.dev>
In-Reply-To: <258801@nixpkgs.nixlore.dev>
References: <258801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258801#issuecomment-1745049233
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think, it would be good to add as a top-level package `netdataNoCloud` which will disable cloud support (and cloud UI I assume) and be tested as part of nixpkgs.

To test the Cloud in `nixos\test`, Internet access is required. I don't know how to do this.
