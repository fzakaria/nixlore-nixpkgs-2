From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: fix build
Date: Tue, 01 Jun 2021 16:07:14 +0000
Message-ID: <125245.c852247844@nixpkgs.nixlore.dev>
In-Reply-To: <125245@nixpkgs.nixlore.dev>
References: <125245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125245#issuecomment-852247844
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is where the failure happen:
```
[73/377] Generating base.wzbrary 3rdparty/discord-rpc/src/libdiscord-rpc.a/serialization.cpp.o.o
FAILED: data/base.wz
cd /build/warzone2100/build/data && /nix/store/zzqzl5lm59mc04fd8f1wbwl7nmxvv1bb-cmake-3.19.7/bin/cmake -E chdir /build/warzone2100/data/base /nix/store/zzqzl5lm59mc04fd8f1wbwl7nmxvv1bb-cmake-3.19.7/bin/cmake -E env LC_ALL=C LC_COLLATE=C /nix/store/r1x76znnx7zj9162l98k93ncmrxaax5n-zip-3.0/bin/zip a -tzip -mtc=off -mx=0 "-xr!.git*" /build/warzone2100/build/data/base.wz palette.txt audio campaigns components effects features gamedesc.lev ruleset.json images messages misc fonts script sequenceaudio shaders stats structs texpages tileset wrf && /nix/store/zzqzl5lm59mc04fd8f1wbwl7nmxvv1bb-cmake-3.19.7/bin/cmake -E chdir /build/warzone2100/build/data/base /nix/store/r1x76znnx7zj9162l98k93ncmrxaax5n-zip-3.0/bin/zip a -tzip -mtc=off -mx=0 "-xr!.git*" /build/warzone2100/build/data/base.wz shaders

zip error: Invalid command arguments (invalid date entered for -t option - use mmddyyyy or yyyy-mm-dd)
```
