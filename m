From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: 2.2.2 -> 3.0.1
Date: Fri, 12 May 2023 17:37:08 +0000
Message-ID: <231301.c1546072113@nixpkgs.nixlore.dev>
In-Reply-To: <231301@nixpkgs.nixlore.dev>
References: <231301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231301#issuecomment-1546072113
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@metiulekm Thank you for going through this, tbh I'm not a cs student nor i know any programming language, so I couldn't dig that.

Sorry I didnt notice it earlier, it searches for FontnamePatcher.py and FontnameTools.py which are supplied in bin/scripts folder.

Your explanation made me realize that nerdfonts already provide stable `FontPatcher.zip`, and it includes just the file needed, so i just extracted, and viola everything works as expected.
We need those two files, and we can just it from zip.

I have tested it on fonts, it patches as expected with every glyphs!

I'm not sure if its the best design, or nix-way to fetch and unzip... But it works!

Please do suggest if there is a better way! If not, ig its ready to go in!
