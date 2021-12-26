From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.janus: 0.7.0 -> 1.0.0
Date: Sun, 26 Dec 2021 23:10:02 +0000
Message-ID: <152168.c1001253372@nixpkgs.nixlore.dev>
In-Reply-To: <152168@nixpkgs.nixlore.dev>
References: <152168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152168#issuecomment-1001253372
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/fzma5cy76x7sf3i89vrzs58vjsij9l4v-python3.8-datasette-0.59.4.drv' failed with exit code 1; last 10 log lines:
  Processing ./datasette-0.59.4-py3-none-any.whl
  Requirement already satisfied: aiofiles<0.9,>=0.4 in /nix/store/8288ri33h0xp2q75vd9gbn59vrdbvcrr-python3.8-aiofiles-0.8.0/lib/python3.8/site-packages (from datasette==0.59.4) (0.8.0)
  Requirement already satisfied: asgi-csrf>=0.9 in /nix/store/l70rpw4lxpc4f5nrixl5g24lms46xkli-python3.8-asgi-csrf-0.9/lib/python3.8/site-packages (from datasette==0.59.4) (0.9)
  Requirement already satisfied: Jinja2<3.1.0,>=2.10.3 in /nix/store/7rzdkpncwzyz5z4n3kv21dvp7g37r2x9-python3.8-Jinja2-3.0.3/lib/python3.8/site-packages (from datasette==0.59.4) (3.0.3)
  Requirement already satisfied: PyYAML<7.0,>=5.3 in /nix/store/8651jk1pa7kpg812xjmqx5a6micw0v8w-python3.8-PyYAML-5.4.1.1/lib/python3.8/site-packages (from datasette==0.59.4) (5.4.1)
  Requirement already satisfied: python-baseconv==1.2.2 in /nix/store/jl5jrmv9ss1r0hy6fr42yyf834d9z5ma-python3.8-python-baseconv-1.2.2/lib/python3.8/site-packages (from datasette==0.59.4) (1.2.2)
  Requirement already satisfied: uvicorn in /nix/store/4qwhr3ggx12mh9f1a7b9ild8z8vqvgxc-python3.8-uvicorn-0.14.0/lib/python3.8/site-packages (from datasette==0.59.4) (0.14.0)
  Requirement already satisfied: click-default-group in /nix/store/yhsqd8cq0i4d58q4cxqa68fas88incai-python3.8-click-default-group-1.2.2/lib/python3.8/site-packages (from datasette==0.59.4) (1.2.2)
  ERROR: Could not find a version that satisfies the requirement janus<0.8,>=0.6.2 (from datasette) (from versions: none)
  ERROR: No matching distribution found for janus<0.8,>=0.6.2
```
