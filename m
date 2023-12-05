From: "Felipecconde" <Felipecconde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kdenlive: cannot set pitch compensation because "MLT must be compiled with the rubberband library"
Date: Tue, 05 Dec 2023 12:13:51 +0000
Message-ID: <201654.c1840677397@nixpkgs.nixlore.dev>
In-Reply-To: <201654@nixpkgs.nixlore.dev>
References: <201654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201654#issuecomment-1840677397
X-GitHub-Login: Felipecconde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just install `rubberband` and it will work.

For Arch-based: `sudo pamac install rubberband` or `sudo pacman -S rubberband`
For Debian-based: `sudo apt install librubberband-dev` or `sudo apt-get install librubberband-dev`

Please, if it works, mark with solved.
