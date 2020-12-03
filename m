From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ovito: 3.3.1 -> 3.3.2
Date: Thu, 03 Dec 2020 09:55:38 +0000
Message-ID: <105747.c737808341@nixpkgs.nixlore.dev>
In-Reply-To: <105747@nixpkgs.nixlore.dev>
References: <105747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105747#issuecomment-737808341
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot test because tracker is broken:

```build of '/nix/store/ahfqn2bc0ynsv9439gqdh98k1j6svkbi-tracker-3.0.1.drv' on 'ssh://nix@eve.thalheim.io' failed: error: --- Error --- nix-daemon
builder for '/nix/store/ahfqn2bc0ynsv9439gqdh98k1j6svkbi-tracker-3.0.1.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
      makedirs(head, exist_ok=exist_ok)
    File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
      makedirs(head, exist_ok=exist_ok)
    File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/os.py", line 223, in makedirs
      mkdir(name, mode)
  PermissionError: [Errno 13] Permission denied: '/usr'
  FAILED: meson-install
  /nix/store/kmnciwbf7m4kcdy6fjdqaamdpy54f41f-meson-0.56.0/bin/meson install --no-rebuild
```
