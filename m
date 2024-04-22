From: "ldtjcdrs" <ldtjcdrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs podman and qemu on darwin don't play well together
Date: Mon, 22 Apr 2024 14:55:58 +0000
Message-ID: <169118.c2069767084@nixpkgs.nixlore.dev>
In-Reply-To: <169118@nixpkgs.nixlore.dev>
References: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-2069767084
X-GitHub-Login: ldtjcdrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also did this using the homebrew support in nix darwin:
```nix
...
              homebrew = {
                enable = true;
                onActivation.upgrade = true;
                taps = [
                  # https://github.com/crc-org/vfkit
                  "cfergeau/crc"
                ];
                brews = [ "vfkit" ];
...
```
