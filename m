From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuxedo-keyboard module isn't loaded after install
Date: Tue, 11 Jan 2022 13:20:47 +0000
Message-ID: <154483.c1009958441@nixpkgs.nixlore.dev>
In-Reply-To: <154483@nixpkgs.nixlore.dev>
References: <154483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154483#issuecomment-1009958441
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardware.tuxedo-keyboard.enable = true;` without explicitly adding the package worked.

A comment in the nix file or (preferably) in the description would be great.

Thanks for the responses!
