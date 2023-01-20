From: "jgonyea" <jgonyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `waydroid first-launch` fails to launch
Date: Fri, 20 Jan 2023 14:33:06 +0000
Message-ID: <211741.c1398474998@nixpkgs.nixlore.dev>
In-Reply-To: <211741@nixpkgs.nixlore.dev>
References: <211741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211741#issuecomment-1398474998
X-GitHub-Login: jgonyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tail of `waydroid log` has the following:
```
% mv /var/lib/waydroid/config_nodes /var/lib/waydroid/lxc/waydroid
(013844) [09:28:08] ERROR: Namespace Gtk not available
(013844) [09:28:08] See also: <https://github.com/waydroid>
(013844) [09:28:08] Traceback (most recent call last):
  File "/nix/store/7c0jjr0jid4xhfdsv13jiwp7q4jl9khi-waydroid-1.3.3/lib/waydroid/tools/__init__.py", line 113, in main
    actions.remote_init_client(args)
  File "/nix/store/7c0jjr0jid4xhfdsv13jiwp7q4jl9khi-waydroid-1.3.3/lib/waydroid/tools/actions/initializer.py", line 205, in remote_init_client
    gi.require_version("Gtk", "3.0")
  File "/nix/store/y09awdg92zm58958q6bc6chacw35pfgm-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available

```
