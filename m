From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.aiohttp` build failure on x86_64-linux as of `b9e05544`
Date: Thu, 08 Jun 2023 06:25:11 +0000
Message-ID: <236552.c1581960730@nixpkgs.nixlore.dev>
In-Reply-To: <236552@nixpkgs.nixlore.dev>
References: <236552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236552#issuecomment-1581960730
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings ! @samuela 

I cant reproduce the build issue ( thats on x86_64-linux )

```
git checkout b9e05544c9b0a382d3416d602791a63ec2e63217
HEAD is now at b9e05544c9b Merge pull request #236466 from SuperSandro2000/dnscontrol

[kirillvr@osaka:~/nixpkgs]$ nix-build -A python39Packages.aiohttp
/nix/store/0ic1yscpxv6w2dpvajr04wys119fs95g-python3.9-aiohttp-3.8.4

```

try flake

```
nix build github:nixos/nixpkgs?rev=b9e05544c9b0a382d3416d602791a63ec2e63217#python39Packages.aiohttp
```

I've noticed from your build log derivation hash doesn't match to what I get
