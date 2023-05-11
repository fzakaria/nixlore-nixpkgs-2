From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdb2pqr: init at 3.6.1
Date: Thu, 11 May 2023 00:47:59 +0000
Message-ID: <231095.c1542986595@nixpkgs.nixlore.dev>
In-Reply-To: <231095@nixpkgs.nixlore.dev>
References: <231095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231095#issuecomment-1542986595
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this log, it looks like a strange thing is happening, calling python 3.11 libraries from a python 3.10 wrapper.🤔
> ```
> Traceback (most recent call last):
>   File "/nix/store/b8acc3hrq1f7mqmm9qbpljsb2vh6nbjb-python3.10-pdb2pqr-3.6.1/bin/.pdb2pqr-wrapped", line 6, in <module>
>     from pdb2pqr.main import main
>   File "/nix/store/m9p5ffig3p6m64zrkszlzykdgli4awsb-python3.11-pdb2pqr-3.6.1/lib/python3.11/site-packages/pdb2pqr/__init__.py", line 10, in <module>
>     from .main import main
> ```
