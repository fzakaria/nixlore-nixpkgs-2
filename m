From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2021-12-25 -> 2022-04-17
Date: Fri, 29 Apr 2022 19:02:34 +0000
Message-ID: <169084.c1113633099@nixpkgs.nixlore.dev>
In-Reply-To: <169084@nixpkgs.nixlore.dev>
References: <169084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169084#issuecomment-1113633099
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is nothing left to do, that is just how nixos development works. Most changes get merged to master, which is tracked by the unstable branches (acting as a sort of rolling release). Twice a year the community does some additional stabilization work and the release managers fork off a stable release.

Some changes are backported to the latest stable release, but those should not include any breaking changes. The home-manager update would not be a candidate for backporting. Do you have any issues with home-manager on stable?
