From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solaar: TypeError: Argument 1 does not allow None as a value
Date: Mon, 05 Apr 2021 19:20:27 +0000
Message-ID: <118622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118622
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Solaar crashes with the following error:
```
Traceback (most recent call last):
  File "/nix/store/48hgb7x5q46xi0vgyach2p8cqirr7c3n-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/__init__.py", line 143, in <lambda>
    application.connect('startup', lambda app, startup_hook:_startup(app,startup_hook,use_tray,show_window), startup_hook)
  File "/nix/store/48hgb7x5q46xi0vgyach2p8cqirr7c3n-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/__init__.py", line 101, in _startup
    window.init(show_window, use_tray)
  File "/nix/store/48hgb7x5q46xi0vgyach2p8cqirr7c3n-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/window.py", line 744, in init
    Gtk.Window.set_default_icon_from_file(_icons.icon_file(NAME.lower()))
TypeError: Argument 0 does not allow None as a value
Traceback (most recent call last):
  File "/nix/store/48hgb7x5q46xi0vgyach2p8cqirr7c3n-solaar-1.0.2/lib/python3.8/site-packages/solaar/ui/__init__.py", line 112, in _activate
    app.add_window(window._window)
TypeError: Argument 1 does not allow None as a value
```
**Notify maintainers**

@spinus @ysndr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118622
