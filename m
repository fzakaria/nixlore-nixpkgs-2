From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.strictyaml: 1.0.6 -> 1.1.0
Date: Sat, 15 Aug 2020 22:24:39 +0000
Message-ID: <95519.c674453022@nixpkgs.nixlore.dev>
In-Reply-To: <95519@nixpkgs.nixlore.dev>
References: <95519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95519#issuecomment-674453022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/lrqjkl6kv178jjd06qavigm2krp94s7r-python2.7-strictyaml-1.1.0.drv' failed with exit code 1; last 10 log lines:
    File "<string>", line 1, in <module>
    File "<string>", line 1, in <lambda>
    File "/nix/store/6xyf4rb6ch0xgf6c7x2p0g6l6k76yqn2-python-2.7.18/lib/python2.7/importlib/__init__.py", line 37, in import_module
      __import__(name)
    File "/nix/store/h5hma45dr2xia7ggbdx5s9qqzk7ycj7v-python2.7-strictyaml-1.1.0/lib/python2.7/site-packages/strictyaml/__init__.py", line 2, in <module>
      from strictyaml.parser import load
    File "/nix/store/h5hma45dr2xia7ggbdx5s9qqzk7ycj7v-python2.7-strictyaml-1.1.0/lib/python2.7/site-packages/strictyaml/parser.py", line 6, in <module>
      from ruamel import yaml as ruamelyaml
  ImportError: No module named ruamel
  builder for '/nix/store/lrqjkl6kv178jjd06qavigm2krp94s7r-python2.7-strictyaml-1.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/9gxikwqz6didiq60y1ixi39bpfdanpjq-env.drv': 1 dependencies couldn't be built
```
I guess it's time to `disabled = isPy27;`.
