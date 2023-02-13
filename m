From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: 3.3.8 -> 3.7.3
Date: Mon, 13 Feb 2023 06:57:33 +0000
Message-ID: <215754.c1427439393@nixpkgs.nixlore.dev>
In-Reply-To: <215754@nixpkgs.nixlore.dev>
References: <215754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215754#issuecomment-1427439393
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird for another reason, too:

the fix @AtaraxiaSjel linked is just copying the prebuilt shader directory to the flutter path. 
BUT, why does that affect us? we are already pulling in the release from Google (https://github.com/NixOS/nixpkgs/blob/81767d7fa41e8b0400d3c675b9bb4667ceddc1ad/pkgs/development/compilers/flutter/default.nix#L23), not from the git repo!

Is this a case of the flutter tool itself somehow messing up the shaders?
