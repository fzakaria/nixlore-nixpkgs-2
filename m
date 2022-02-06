From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: 1.9.0 -> 1.10.2; python3Packages.torchvision: 0.11.2 -> 0.11.3
Date: Sun, 06 Feb 2022 19:08:49 +0000
Message-ID: <158185.c1030894467@nixpkgs.nixlore.dev>
In-Reply-To: <158185@nixpkgs.nixlore.dev>
References: <158185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158185#issuecomment-1030894467
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only new failure `nixpkgs-review` gave me on nixos x86_64:

```
builder for '/nix/store/mk59iysx4vikawl4jw1nk268jw0rl27v-python3.9-boxx-0.9.9.drv' failed with exit code 1; last 10 log lines:
      switch_backend(rcParams["backend"])
    File "/nix/store/rr9mlvqwjzfd88xfrpcwfvc3y8wqmzln-python3.9-matplotlib-3.5.1/lib/python3.9/site-packages/matplotlib/pyplot.py", line 275, in switch_backend
      raise ImportError(
  ImportError: Cannot load backend 'TkAgg' which requires the 'tk' interactive framework, as 'headless' is currently running


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
```
