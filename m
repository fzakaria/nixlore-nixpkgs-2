From: "owen-d" <owen-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 07 Sep 2021 00:34:35 +0000
Message-ID: <124308.c913912997@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-913912997
X-GitHub-Login: owen-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbalme great eye, thank you for the advice and thorough explanation!

After running `nix-env -e steam`, I can see it now uses the updated path and loads correctly. 
```
$ which steam
/run/current-system/sw/bin/steam
```
