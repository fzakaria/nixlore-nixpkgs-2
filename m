From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: build failure since staging-next 2022-07-29
Date: Tue, 09 Aug 2022 23:47:12 +0000
Message-ID: <185808.c1209999921@nixpkgs.nixlore.dev>
In-Reply-To: <185808@nixpkgs.nixlore.dev>
References: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808#issuecomment-1209999921
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-22.05
```
/nix/store/ag2bpk0lzjvj409znklrz5krkpc5imzs-gcc-wrapper-11.3.0/bin/as@ ⇒ /nix/stor/wp7kc5y840ldi5sd8j81fj4dabccff2d-binutils-wrapper-2.38/bin/as
```

master
```
/nix/store/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/as@ ⇒ /nix/stor/klgmnpyyan0gg6ra6d40qmjqs39cj1cf-binutils-wrapper-2.38/bin/as
```

so no difference there

the only difference is that gcc-wrapper contains more symlinks to binutils because the wrapper now has all of them https://github.com/NixOS/nixpkgs/blob/33c6cdd2d1e89d657a844556ebc6c7df02b87791/pkgs/build-support/cc-wrapper/default.nix#L197-L203
