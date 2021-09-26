From: "akiross" <akiross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python pylint depandancy astroid-2.5.1.drv failed with exit code 1
Date: Sun, 26 Sep 2021 17:25:54 +0000
Message-ID: <137001.c927341006@nixpkgs.nixlore.dev>
In-Reply-To: <137001@nixpkgs.nixlore.dev>
References: <137001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137001#issuecomment-927341006
X-GitHub-Login: akiross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that also `jupyterlab` is affected by astroid-2.5.1 using channel `nixos-21.05` freshly updated. The following fails to build:

```
nix-shell -p 'python39.withPackages (ps: [ ps.jupyterlab ])'
```

I had no issues with unstable channel.
