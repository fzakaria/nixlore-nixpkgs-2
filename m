From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Fri, 03 Mar 2023 12:52:16 +0000
Message-ID: <179701.c1453488328@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1453488328
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re the `nix store` command, definitely only this works:
> 
> ```
> nix store ping --store 'ssh-ng://builder@localhost?ssh-key=/etc/nix/builder_ed25519'
> ```
> 
> If I include the arch it thinks it's part of the key path and fails.

Strange...

> Whoa. I added the overlay in that link and bam. It compiled!

Magic! Let me know if it boots on the Pi okay.
