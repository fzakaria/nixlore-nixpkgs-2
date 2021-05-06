From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 06 May 2021 14:37:12 +0000
Message-ID: <105026.c833575286@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-833575286
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I believe the /nix partition somehow caused latest osx bigsur 11.3.1 to kill my apple silicon M1 computer entierly.
> 
> As a counterpoint, I'm running Nix on an M1 MacBook Pro 13" and the update to 11.3.1 did not have any impact on my machine. FileVault is enabled on this machine, FWIW.

very comforting. I had filevault, apfs encryption too (on /data and /Machintosh HD, apfs was the /nix partition from disk utils).
