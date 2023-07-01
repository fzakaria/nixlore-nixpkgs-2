From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Sat, 01 Jul 2023 12:10:36 +0000
Message-ID: <239424.c1615876261@nixpkgs.nixlore.dev>
In-Reply-To: <239424@nixpkgs.nixlore.dev>
References: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1615876261
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short summary, because in the meanwhile I know that other people have the same issue with unstable:
`$ nix run nixpkgs#avidemux`
/nix/store/jdzg2ghp71gg07yn3cvwdp66fgc5z8pd-avidemux-2.8.1/bin/avidemux: error while loading shared libraries: libADM_coreVideoCodec6.so: cannot open shared object file: No such file or directory

But stable (23.05) works like a charm:
`$ nix run nixpkgs/nixos-23.05#avidemux`

If someone is searching for a workaround...
