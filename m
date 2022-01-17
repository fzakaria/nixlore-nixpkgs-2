From: "tasmo" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 17 Jan 2022 21:42:20 +0000
Message-ID: <148479.c1014906166@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-1014906166
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpotier I get now the following error:

```make
/nix/store/cdm6zywd51mbabxhklsixwcskv4n70s3-binutils-2.35.2/bin/ld: cannot find -lRack
collect2: error: ld returned 1 exit status
make[1]: *** [../../compile.mk:62: plugin.so] Error 1
make[1]: Leaving directory '/build/source/plugins/Fundamental'
make: *** [Makefile:280: plugins] Error 2
```
