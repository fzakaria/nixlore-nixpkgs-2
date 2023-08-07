From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 07 Aug 2023 20:21:41 +0000
Message-ID: <241558.c1668519450@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-1668519450
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now builds fine but when I try to run the binary it throws this error:
```
./result/bin/gradio
Traceback (most recent call last):
  File "/nix/store/3nap39bl8f7wbrbzfkl1dbj15lnab8aj-python3.10-gradio-3.20.1/bin/.gradio-wrapped", line 6, in <module>
    from gradio.reload import run_in_reload_mode
  File "/nix/store/3nap39bl8f7wbrbzfkl1dbj15lnab8aj-python3.10-gradio-3.20.1/lib/python3.10/site-packages/gradio/__init__.py", line 3, in <module>
    import gradio.components as components
  File "/nix/store/3nap39bl8f7wbrbzfkl1dbj15lnab8aj-python3.10-gradio-3.20.1/lib/python3.10/site-packages/gradio/components.py", line 33, in <module>
    from gradio.blocks import Block, BlockContext
  File "/nix/store/3nap39bl8f7wbrbzfkl1dbj15lnab8aj-python3.10-gradio-3.20.1/lib/python3.10/site-packages/gradio/blocks.py", line 24, in <module>
    from gradio import (
  File "/nix/store/3nap39bl8f7wbrbzfkl1dbj15lnab8aj-python3.10-gradio-3.20.1/lib/python3.10/site-packages/gradio/networking.py", line 17, in <module>
    from gradio.routes import App
  File "/nix/store/3nap39bl8f7wbrbzfkl1dbj15lnab8aj-python3.10-gradio-3.20.1/lib/python3.10/site-packages/gradio/routes.py", line 25, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
