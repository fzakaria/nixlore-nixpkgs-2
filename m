From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: remove setuptools dependency
Date: Fri, 18 Aug 2023 01:44:40 +0000
Message-ID: <249837.c1683212683@nixpkgs.nixlore.dev>
In-Reply-To: <249837@nixpkgs.nixlore.dev>
References: <249837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249837#issuecomment-1683212683
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/pxbcnwa0q5ny0rkay3qhqrnm9qb79rnd-corrscope-0.8.1-test-version.drv'...
env HOME=$TMPDIR /nix/store/liacsbhkqqlkzj0j2hi8p33sh7vj6x60-corrscope-0.8.1/bin/corr --version returned a non-zero exit code.
Traceback (most recent call last):
  File "/nix/store/liacsbhkqqlkzj0j2hi8p33sh7vj6x60-corrscope-0.8.1/bin/.corr-wrapped", line 6, in <module>
    from corrscope.cli import main
  File "/nix/store/liacsbhkqqlkzj0j2hi8p33sh7vj6x60-corrscope-0.8.1/lib/python3.10/site-packages/corrscope/cli.py", line 9, in <module>
    from corrscope.channel import ChannelConfig
  File "/nix/store/liacsbhkqqlkzj0j2hi8p33sh7vj6x60-corrscope-0.8.1/lib/python3.10/site-packages/corrscope/channel.py", line 7, in <module>
    from ruamel.yaml.comments import CommentedMap
ModuleNotFoundError: No module named 'ruamel.yaml'
```
This PR did not cause this, but just in case.
