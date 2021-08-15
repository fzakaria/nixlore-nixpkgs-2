From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emote: init at 2.0.0
Date: Sun, 15 Aug 2021 02:00:42 +0000
Message-ID: <134096.c898983345@nixpkgs.nixlore.dev>
In-Reply-To: <134096@nixpkgs.nixlore.dev>
References: <134096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134096#issuecomment-898983345
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-shell -p emote --run emote                                                                                                                 emote 
Traceback (most recent call last):
  File "/nix/store/j1swaj3mxlnlkx2cfnf9k00b83sv2k21-python3.9-pygobject-3.40.1/lib/python3.9/site-packages/gi/importer.py", line 137, in load_module
    introspection_module = get_introspection_module(namespace)
  File "/nix/store/j1swaj3mxlnlkx2cfnf9k00b83sv2k21-python3.9-pygobject-3.40.1/lib/python3.9/site-packages/gi/module.py", line 257, in get_introspection_module
    module = IntrospectionModule(namespace, version)
  File "/nix/store/j1swaj3mxlnlkx2cfnf9k00b83sv2k21-python3.9-pygobject-3.40.1/lib/python3.9/site-packages/gi/module.py", line 109, in __init__
    repository.require(namespace, version)
gi.RepositoryError: Typelib file for namespace 'Pango', version '1.0' not found

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/iq1p03iwrr51py64jgpm1268p2qqz7dm-emote-2.0.0/bin/.emote-wrapped", line 6, in <module>
    from emote.__init__ import main
  File "/nix/store/iq1p03iwrr51py64jgpm1268p2qqz7dm-emote-2.0.0/lib/python3.9/site-packages/emote/__init__.py", line 7, in <module>
    from gi.repository import Gtk, Keybinder
  File "/nix/store/j1swaj3mxlnlkx2cfnf9k00b83sv2k21-python3.9-pygobject-3.40.1/lib/python3.9/site-packages/gi/importer.py", line 139, in load_module
    raise ImportError(e)
ImportError: Typelib file for namespace 'Pango', version '1.0' not found
```
