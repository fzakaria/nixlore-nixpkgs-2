From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Sun, 31 Jul 2022 18:23:51 +0000
Message-ID: <178442.c1200475203@nixpkgs.nixlore.dev>
In-Reply-To: <178442@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#issuecomment-1200475203
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I didn't mean to retrigger the cross builds by editing the message… :sweat: 

I think this should be okay for review now. I'd especially appreciate some eyes on that cross stuff cuz that's still relatively new territory to me. I also want to look into setting up a cross-fbc at some point: On the building side it should just be some additional `postBuild` & `postInstall` phases to build & ship the targetPlatform's rtlib etc but I haven't looked into what I need to tell Nix w/r/t targetPlatform dependencies… Maybe another time ^^".

I'll try rebasing another branch with an fbc project on this as an in-the-field test when I have more time, but the included tests have me *semi*-confident that I didn't bork anything.
