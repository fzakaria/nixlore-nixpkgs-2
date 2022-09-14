From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Wed, 14 Sep 2022 17:52:53 +0000
Message-ID: <186697.c1247112686@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1247112686
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the host support of jupyter is working. Can someone verify it?

Jupyter
```
$quarto check jupyter                     

[✓] Checking Python 3 installation....OK
      Version: 3.10.5
      Path: /nix/store/krk6xa3wz0b0pidsimzbr82n1daffdyh-python3-3.10.5-env/bin/python3.10
      Jupyter: 4.9.2
      Kernels: python3

(/) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled
[✓] Checking Jupyter engine render....OK
```
