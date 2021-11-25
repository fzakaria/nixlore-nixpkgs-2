From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.6 -> 1.18.1
Date: Thu, 25 Nov 2021 10:47:00 +0000
Message-ID: <141148.c979085175@nixpkgs.nixlore.dev>
In-Reply-To: <141148@nixpkgs.nixlore.dev>
References: <141148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141148#issuecomment-979085175
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as it's tested to build and run fine on darwin and it's explicitly updated to `buildGo117Module` and we make sure it has a new `vendorSha256` to mitigate #144667 don't see why we can't use it
