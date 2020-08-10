From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molotov: init at 4.2.2
Date: Mon, 10 Aug 2020 22:34:18 +0000
Message-ID: <92884.c671623146@nixpkgs.nixlore.dev>
In-Reply-To: <92884@nixpkgs.nixlore.dev>
References: <92884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92884#issuecomment-671623146
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > integrated your variations, last week end I tried to only extract the binary from the appimage, but was stuck with a SIGTRAP error (I think due to chrome-sandbox requiring suid, but I am not sure).
> 
> You can try with https://github.com/apeyroux/molotov.nix

Well using wrapType2 it is also ok on my side, it doesn't work if I try to extract just the app from the appimage + buildFHSEnv machinery
