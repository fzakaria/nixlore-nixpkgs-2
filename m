From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blocksat-cli: 0.4.0 -> 0.4.1
Date: Sun, 14 Nov 2021 18:57:41 +0000
Message-ID: <145970.c968345042@nixpkgs.nixlore.dev>
In-Reply-To: <145970@nixpkgs.nixlore.dev>
References: <145970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145970#issuecomment-968345042
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this supposed to fail?
```
[nix-shell:~/.cache/nixpkgs-review/pr-145970]$ blocksat-cli --help
Traceback (most recent call last):
  File "/nix/store/z9889pppvbg7hb08sg20d2776chaqnwq-python3.9-blocksat-cli-0.4.1/bin/.blocksat-cli-wrapped", line 6, in <module>
    from blocksatcli.main import main
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/main.py", line 11, in <module>
    from . import config, util, instructions, gqrx, bitcoin, sdr, rp, \
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/sdr.py", line 9, in <module>
    from . import config, defs, util, dependencies, monitoring, tsp
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/monitoring.py", line 12, in <module>
    from . import defs, config, monitoring_api
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/monitoring_api.py", line 15, in <module>
    from .api import api
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/api/api.py", line 14, in <module>
    from . import msg as api_msg
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/api/msg.py", line 11, in <module>
    from .fec import Fec
  File "/nix/store/ggx0m471x762szrxrr1m790yddjnybqy-python3.8-blocksat-cli-0.4.1/lib/python3.8/site-packages/blocksatcli/api/fec.py", line 7, in <module>
    import zfec
  File "/nix/store/58ba1x82myvlyhkb2aanrb8mmgh074as-python3.8-zfec-1.5.5/lib/python3.8/site-packages/zfec/__init__.py", line 13, in <module>
    from ._fec import Encoder, Decoder, Error
ModuleNotFoundError: No module named 'zfec._fec'
```
