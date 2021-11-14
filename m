From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blocksat-cli: 0.4.0 -> 0.4.1
Date: Sun, 14 Nov 2021 19:16:52 +0000
Message-ID: <145970.c968348052@nixpkgs.nixlore.dev>
In-Reply-To: <145970@nixpkgs.nixlore.dev>
References: <145970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145970#issuecomment-968348052
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems odd:
```
  File "/nix/store/z9889pppvbg7hb08sg20d2776chaqnwq-python3.9-blocksat-cli-0.4.1/bin/.blocksat-cli-wrapped", line 6, in <module>
    from blocksatcli.main import main
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/main.py", line 11, in <module>
    from . import config, util, instructions, gqrx, bitcoin, sdr, rp, \
```
I can see both python3.8 and python3.9 there
