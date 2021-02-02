From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 19:00:56 +0000
Message-ID: <100655.c771893791@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771893791
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took me a while to compile even with the Cachix, thanks for uploading, dunno how long it would have taken without it. The same line jumps out to me when starting games with Proton (I'm running nvidia though and had to temporarily remove quite a few things from my config as to not recompile every little thing)
```
lsusb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

also: you've written `~/.steam/root/steamapps/SteamLinuxRuntime_soldier/pressure-vessel`, it should probably be `~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/` (missed the `common` folder)
