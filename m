From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb-run: refactor && add update script
Date: Sun, 10 Apr 2022 20:00:20 +0000
Message-ID: <167233.c1094358447@nixpkgs.nixlore.dev>
In-Reply-To: <167233@nixpkgs.nixlore.dev>
References: <167233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167233#issuecomment-1094358447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am overwriting xterm to a dummy package because I don't want its icon in my applications and it is enforced when using something with X here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L670 . Now I need to rebuild a bunch of stuff just because the test here uses it. Any ideas how to solve that in a nice way?
