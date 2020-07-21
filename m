From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Tue, 21 Jul 2020 18:39:22 +0000
Message-ID: <92997.c662037456@nixpkgs.nixlore.dev>
In-Reply-To: <92997@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#issuecomment-662037456
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what do you mean it doesn't appear to python, it looks like it is ok on my side ..

I usually use : 
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 92997 -p 'python38.withPackages (ps:  with ps; [ pyrealsense2])'"
