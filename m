From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 1.23.0 -> 1.23.1
Date: Sat, 05 Dec 2020 05:21:23 +0000
Message-ID: <105850.c739128761@nixpkgs.nixlore.dev>
In-Reply-To: <105850@nixpkgs.nixlore.dev>
References: <105850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105850#issuecomment-739128761
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: --- Error --- nix-daemon
builder for '/nix/store/97p23vk8rnm4lrv07p6ni3ipj9hqk2n3-tracker-3.0.1.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
      makedirs(head, exist_ok=exist_ok)
    File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
      makedirs(head, exist_ok=exist_ok)
    File "/nix/store/i9lzacdfrwlj1ayw551c016s0fq71p7j-python3-3.8.6/lib/python3.8/os.py", line 223, in makedirs
      mkdir(name, mode)
  PermissionError: [Errno 13] Permission denied: '/usr'
  FAILED: meson-install 
  /nix/store/kmnciwbf7m4kcdy6fjdqaamdpy54f41f-meson-0.56.0/bin/meson install --no-rebuild
  ninja: build stopped: subcommand failed.
```
