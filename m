From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miru: init at 4.5.10
Date: Sat, 25 Nov 2023 20:10:46 +0000
Message-ID: <172872.c1826410918@nixpkgs.nixlore.dev>
In-Reply-To: <172872@nixpkgs.nixlore.dev>
References: <172872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172872#issuecomment-1826410918
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Reviewed points

Result of `nixpkgs-review pr 172872` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- miru

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build
- [X] `AppImage` application states its `sourceProvenance` as `binaryNativeCode`

# Possible improvements

- The `mainProgram` meta attribute does not match the binary under `$out/bin`:
  instead of `miru`, there's a `miru-4.5.5`. An explicit copy of the
  binary to `$out/bin/miru` should fix it.
