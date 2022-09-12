From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 12 Sep 2022 10:53:08 +0000
Message-ID: <186697.c1243561931@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1243561931
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I just tried all of your suggestions @sepiabrown (expect the flake) and it works now:

```
└─> quarto check all

[✓] Checking Quarto installation......OK
      Version: 1.1.189
      Path: /nix/store/4snsf4wr7ca8rzr3rx7dybk7as4fp46l-quarto-1.1.189/bin

[✓] Checking basic markdown render....OK

[✓] Checking Python 3 installation....OK
      Version: 3.10.6
      Path: /nix/store/mbijmzn1v7x38jgr6m07qfswwnfs9dl8-python3-3.10.6-env/bin/python3.10
      Jupyter: 4.9.2
      Kernels: julia-1.7, julia-1.8, python3

(-) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK

[✓] Checking R installation...........(None)

      Unable to locate an installed version of R.
      Install R from https://cloud.r-project.org/
```

I also just tested a html render and that worked perfectly for the first time.

Note: I left out all of the R stuff, because I don't need any of it.
