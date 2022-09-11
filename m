From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sun, 11 Sep 2022 11:01:11 +0000
Message-ID: <186697.c1242939295@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1242939295
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think your are on the right way but I get always with your changes ([1f0da41](https://github.com/NixOS/nixpkgs/commit/1f0da41d4f83971e30658a1318f1908640ba0868)) the same error that you have marked to resolve.
> 
> How can I reproduce the error?

I also still get the same error message. I just build the most current package and get
```
└─> quarto check all

[✓] Checking Quarto installation......OK
      Version: 1.0.38
      Path: /nix/store/dwb7z32vr6d3r2mlfd3ynd6mly4y53hd-quarto-1.0.38/bin

[✓] Checking basic markdown render....OK

ERROR: NotFound: No such file or directory (os error 2), remove '/home/leon/.cache/quarto/sass/397ef2e52d54cf686e4908b90039e9db.css'
```

or
```
└─> quarto check jupyter

[✓] Checking Python 3 installation....OK
      Version: 3.10.6
      Path: /nix/store/x7rgqjrlim6irhdr0rcz2kiixbqf6hlw-python3-3.10.6-env/bin/python3.10
      Jupyter: 4.9.2
      Kernels: julia-1.7, julia-1.8, python3

(/) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK

ERROR: NotFound: No such file or directory (os error 2), remove '/home/leon/.cache/quarto/sass/397ef2e52d54cf686e4908b90039e9db.css'
```
