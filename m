From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell fails to start "no such file"
Date: Sat, 10 Jul 2021 00:32:53 +0000
Message-ID: <114183.c877522567@nixpkgs.nixlore.dev>
In-Reply-To: <114183@nixpkgs.nixlore.dev>
References: <114183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114183#issuecomment-877522567
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to use mamba similar to the conda way (not sure if this is the recommended way).

```shell
nix-shell -p conda micromamba
$ conda-shell
$ micromamba ...
```

I see how you can use micromamba outside of the conda-shell as well. But if you want to activate an environment you'll need to be in `conda-shell`. @mausch correct me if there is a better way.
