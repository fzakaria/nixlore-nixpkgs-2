From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Fri, 19 Aug 2022 14:37:50 +0000
Message-ID: <186963.c1220756660@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1220756660
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arg, I'm doing too many things on too many computers...

Yes, I get the same value :)

However, this path is empty on this machine:
```
lla /nix/store/m8gaz5dry2q4zpnbqr103kd15fvv4hnx-linux-5.18.16-modules-shrunk/lib/firmware/                                                        
dr-xr-xr-x root root 2 B Thu Jan  1 01:00:01 1970  .
dr-xr-xr-x root root 4 B Thu Jan  1 01:00:01 1970  ..
```
