From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rbdoom-3-bfg: Crash on startup with GOG version
Date: Thu, 18 Apr 2024 19:10:50 +0000
Message-ID: <236005.c2064998081@nixpkgs.nixlore.dev>
In-Reply-To: <236005@nixpkgs.nixlore.dev>
References: <236005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236005#issuecomment-2064998081
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Zaechus -- much appreciated. I had completely missed the fact that I needed additional assets aside from the EXE and GoG base directory.

I guess the extra 6GB file is needed for ~the enhanced graphics.~ Just pre-calculated assets that can be derived? 

It would be nice to get the nix package to download the 7z lite archive from github, but I guess we have a chicken + egg situation as we can't include the GoG release in the package derivation, which is required in order to apply the 7z patch
