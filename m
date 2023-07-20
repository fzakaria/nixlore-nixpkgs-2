From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xkeyboardconfig_custom: update for 2.39
Date: Thu, 20 Jul 2023 13:32:19 +0000
Message-ID: <244174.c1643934571@nixpkgs.nixlore.dev>
In-Reply-To: <244174@nixpkgs.nixlore.dev>
References: <244174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244174#issuecomment-1643934571
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, although I think this is my fault; I'm running the x server from my nixos config and setxkbmap from the home-manager config. I had not switched nixos to follow the same version of nixpkgs as home-manager, so it was using the old xorg. 
Similarly, on my other laptop ubuntu provides xorg, so it's a different version than setxkbmap. I can fix it on my side, and that's probably the only way if it's a mismatch between xorg and setxkbmap
Note: i did just that and things seem fine now. Sorry for the noise
