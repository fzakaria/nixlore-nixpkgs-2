From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.14 -> 0.0.15
Date: Tue, 25 May 2021 12:28:02 +0000
Message-ID: <124336.c847826429@nixpkgs.nixlore.dev>
In-Reply-To: <124336@nixpkgs.nixlore.dev>
References: <124336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124336#issuecomment-847826429
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something broke it. Related https://github.com/NixOS/nixpkgs/issues/124368
```
% nix-shell -I nixpkgs=https://github.com/wearemnr/nixpkgs/archive/refs/heads/master.tar.gz -p discord                                                                     :(
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev
copying path '/nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~]$ Discord 
/nix/store/2614f2y7n0ch0p8gdrvri3mchfm80wpn-discord-0.0.15/bin/Discord: error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory
```
