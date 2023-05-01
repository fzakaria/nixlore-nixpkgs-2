From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.19.0 -> 1.20.0
Date: Mon, 01 May 2023 14:30:09 +0000
Message-ID: <229282.c1529777195@nixpkgs.nixlore.dev>
In-Reply-To: <229282@nixpkgs.nixlore.dev>
References: <229282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229282#issuecomment-1529777195
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failed to launch with
```
he/nixpkgs-review/pr-229282 via ❄️  IMPURE (review-shell) 
(ins)➜ results/komikku/bin/komikku 

(komikku:514493): Adwaita-WARNING **: 16:29:32.182: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
DB version 12
Error: An unhandled exception occurs
Traceback (most recent call last):
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 124, in do_command_line
    self.do_activate()
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 119, in do_activate
    self.window = ApplicationWindow(application=self, title='Komikku', icon_name=self.application_id)
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 274, in __init__
    self.assemble_window()
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/application.py", line 386, in assemble_window
    self.preferences = Preferences(self)
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/preferences.py", line 80, in __init__
    self.set_config_values()
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/preferences.py", line 346, in set_config_values
    self.servers_settings_subpage = PreferencesServersSettingsSubpage(self)
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/preferences.py", line 494, in __init__
    self.populate()
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/preferences.py", line 609, in populate
    if self.keyring_helper.is_disabled or not self.keyring_helper.has_recommended_backend:
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/models/keyring.py", line 52, in has_recommended_backend
    return self.keyring is not None and not isinstance(self.keyring, keyring.backends.fail.Keyring)
  File "/nix/store/dgdvys47vkwz5yx4nw0dl16kg0wms7qc-komikku-1.20.0/lib/python3.10/site-packages/komikku/models/keyring.py", line 62, in keyring
    if isinstance(current_keyring_backend, keyring.backends.chainer.ChainerBackend):
AttributeError: module 'keyring.backends' has no attribute 'chainer'
```
