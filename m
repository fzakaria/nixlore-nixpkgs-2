From: "zyansheep" <zyansheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nixos-rebuild fails with memory allocation for gzip -d
Date: Tue, 25 May 2021 16:54:25 +0000
Message-ID: <124215.c848047137@nixpkgs.nixlore.dev>
In-Reply-To: <124215@nixpkgs.nixlore.dev>
References: <124215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124215#issuecomment-848047137
X-GitHub-Login: zyansheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it did... I just decided to give up and rebuild nixos through a live usb. I should've thought ahead to make a custom flake usb because flakes are kinda annoying to enable...

Now I am back in and it was able to rebuild one time, but then when I tried to change the config, it immediately went back to `install-info: Cannot allocate memory for gzip -d`

Edit: it didn't work when I didn't run it with doas and extra-sandbox-paths, but with doas it works fine... I am confused...
Edit: seems to be working normally now... thanks for the help!
