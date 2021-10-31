From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad: Don't add ghc to the closure when 'config' is set
Date: Sun, 31 Oct 2021 10:57:25 +0000
Message-ID: <143886.c955678120@nixpkgs.nixlore.dev>
In-Reply-To: <143886@nixpkgs.nixlore.dev>
References: <143886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143886#issuecomment-955678120
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually do that for a small computer plugged to my TV, which I use only for streaming services. I build the system on my main computer, `nix copy` it and run `switch-to-configuration` through ssh.

Otherwise, it's mainly for the satisfaction of trimming down the system and removing mutable parts.
