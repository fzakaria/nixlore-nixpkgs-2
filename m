From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Sat, 15 Jan 2022 05:06:02 +0000
Message-ID: <150618.c1013613492@nixpkgs.nixlore.dev>
In-Reply-To: <150618@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#issuecomment-1013613492
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewchambers 
We should able to install broken packages with `NIXPKGS_ALLOW_BROKEN=1`.  Failing tests prevent installing packages even with `NIXPKGS_ALLOW_BROKEN=1`.
