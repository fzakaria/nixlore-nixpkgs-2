From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string context lost in `linkFarm`
Date: Sat, 14 May 2022 23:09:09 +0000
Message-ID: <173059.c1126824822@nixpkgs.nixlore.dev>
In-Reply-To: <173059@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059#issuecomment-1126824822
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But now giving an absolute out of store path with a space (which worked before) would break in weird ways

This is the point of the patch and I'm not too fan of adding a special case for absolute path. What if the absolute path is `/etc/nixos/something` or is derived from an environment variable ?
