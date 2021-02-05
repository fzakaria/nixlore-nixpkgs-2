From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2021.2.0 -> 2021.2.1
Date: Fri, 05 Feb 2021 22:19:47 +0000
Message-ID: <112038.c774319135@nixpkgs.nixlore.dev>
In-Reply-To: <112038@nixpkgs.nixlore.dev>
References: <112038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112038#issuecomment-774319135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many test jobs does it start for you?

If I read it correctly it starts 4 and I have cores set to 4 in nix.conf.

```
============================= test session starts ==============================                                                                                                            platform linux -- Python 3.8.7, pytest-6.1.2, py-1.9.0, pluggy-0.13.1
rootdir: /build/source, configfile: pyproject.toml
plugins: aiohttp-0.3.0, xdist-2.1.0, forked-1.3.0, requests-mock-1.8.0
gw0 [3033] / gw1 [3033] / gw2 [3033] / gw3 [3033]
........................................................................ [  2%]
```
