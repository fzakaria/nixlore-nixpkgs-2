From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Thu, 26 Oct 2023 14:19:35 +0000
Message-ID: <251365.c1781228672@nixpkgs.nixlore.dev>
In-Reply-To: <251365@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#issuecomment-1781228672
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure how different these OSs are, but as expected i didn't quite manage to get this up and running on nixos yet:

- `cosmic-panel`: running separately from the command-line yields `ERROR Failed to connect to the notifications daemon Ok(Err(environment variable not found))`
- `cosmic-applets`: applications listed in `ls /nix/store/*-cosmic-applets*/bin/` seem to do nothing when run from the command-line 
- `cosmic-comp`: running yields `ERROR smithay::xwayland::xserver: XWayland crashed at startup, will not try to restart it.`

i'd be curious if anyone has had more success there. :pray:
