From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.11.0 -> 7.12.1
Date: Thu, 22 Sep 2022 10:34:38 +0000
Message-ID: <184096.c1254838212@nixpkgs.nixlore.dev>
In-Reply-To: <184096@nixpkgs.nixlore.dev>
References: <184096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184096#issuecomment-1254838212
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xvapx Unable to run the program :(
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-184096]$ ./results/tribler/bin/tribler 
> INFO:__main__:Run Tribler: Namespace(torrent='', core=False, gui_test_mode=False, allow_code_injection=False, trace_exception=False, trace_debug=False, testnet=False, chant_testnet=False, trustchain_testnet=False, tunnel_testnet=False)
> INFO:__main__:Root state dir: /home/onny/.Tribler
> Traceback (most recent call last):
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/run_tribler.py", line 96, in <module>
>     from tribler.gui.start_gui import run_gui
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/tribler/gui/start_gui.py", line 20, in <module>
>     from tribler.gui.tribler_app import TriblerApplication
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/tribler/gui/tribler_app.py", line 10, in <module>
>     from tribler.gui.single_application import QtSingleApplication
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/tribler/gui/single_application.py", line 11, in <module>
>     from tribler.gui.tribler_window import TriblerWindow
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/tribler/gui/tribler_window.py", line 62, in <module>
>     from tribler.gui.core_manager import CoreManager
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/tribler/gui/core_manager.py", line 9, in <module>
>     from tribler.gui.event_request_manager import EventRequestManager
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/tribler/gui/event_request_manager.py", line 8, in <module>
>     from tribler.core import notifications
>   File "/nix/store/wcvrkivcrxxlqr58n41sn8vs7r2frjrr-tribler-7.12.0/src/tribler/core/notifications.py", line 3, in <module>
>     from ipv8.messaging.anonymization.tunnel import Circuit
> ModuleNotFoundError: No module named 'ipv8'
> ```
@xvapx @viric still broken
