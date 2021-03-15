From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_scr?= =?utf-8?q?ipt_to_generate_plugins?=
Date: Mon, 15 Mar 2021 22:35:17 +0000
Message-ID: <108363.c799800482@nixpkgs.nixlore.dev>
In-Reply-To: <108363@nixpkgs.nixlore.dev>
References: <108363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363#issuecomment-799800482
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi / @AndersonTorres: Looks like one of these might have the wrong github revision?

```
$ nix build -f . kakounePlugins.powerline-kak
builder for '/nix/store/jzr6672x19bpzwapvncry8h1rsw9g8k9-source.drv' failed with exit code 1; last 7 log lines:
  
  trying https://github.com/jdugan6240/powerline.kak/archive/322a760daa099d519ff50d14c29b27f3e2af00d1.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
  error: cannot download source from any mirror
cannot build derivation '/nix/store/ab4z3f4rw1vh0gcrn3wf6ngw9407wpn6-kakplugin-powerline-kak-2021-02-15.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/ab4z3f4rw1vh0gcrn3wf6ngw9407wpn6-kakplugin-powerline-kak-2021-02-15.drv' failed
```
