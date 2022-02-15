From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MediaElch does not find libmediainfo
Date: Tue, 15 Feb 2022 17:03:57 +0000
Message-ID: <159918.c1040536076@nixpkgs.nixlore.dev>
In-Reply-To: <159918@nixpkgs.nixlore.dev>
References: <159918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159918#issuecomment-1040536076
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As found by @Stunkymonkey in https://github.com/Komet/MediaElch/issues/1414 it works perfectly with 

```
LD_LIBRARY_PATH=/nix/store/pb1b3gj5c2dmgjklag0kpxl6k0px8qan-libmediainfo-21.09/lib:$LD_LIBRARY_PATH MediaElch
```
