From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Sat, 12 Dec 2020 13:19:25 +0000
Message-ID: <106638.c743755234@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-743755234
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu how do I test this? Just building and running from `result/bin/anki` doesn't seem to do much:
```
vika@primrose ~ $ result-anki-bin/bin/anki
  File "runanki.py", line 4, in <module>
  File "aqt/__init__.py", line 399, in run
  File "aqt/__init__.py", line 445, in _run
  File "aqt/profiles.py", line 92, in setupMeta
  File "aqt/profiles.py", line 456, in _loadMeta
resetting corrupt _global
Qt warning: Failed to load client buffer integration: "wayland-egl"
Qt warning: Available client buffer integrations: ()
Qt warning: No shell integration named "xdg-shell" found
Qt warning: No shell integration named "xdg-shell-v6" found
Qt warning: No shell integration named "wl-shell" found
Qt warning: No shell integration named "ivi-shell" found
Qt warning: Loading shell integration failed.
Qt warning: Attempted to load the following shells ("xdg-shell", "xdg-shell-v6", "wl-shell", "ivi-shell")
```
